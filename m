From: "Lykos153" <Lykos153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yaookctl - dependency 'minio' missing
Date: Thu, 20 Aug 2026 11:30:06 +0000
Message-ID: <554432.c5355258407@nixpkgs.nixlore.dev>
In-Reply-To: <554432@nixpkgs.nixlore.dev>
References: <554432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554432#issuecomment-5355258407
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #554666, I bumped the version, added minio as dependency and also added a check that imports all submodules to detect new dependencies in the future. `import yaookctl.cli` or `import yaookctl.galera` would have shown the missing dependency on minio here.
