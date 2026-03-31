From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: fix pandoc server
Date: Tue, 31 Mar 2026 09:09:12 +0000
Message-ID: <505036.c4161087973@nixpkgs.nixlore.dev>
In-Reply-To: <505036@nixpkgs.nixlore.dev>
References: <505036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505036#issuecomment-4161087973
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are we even using embed_data_files? We should be able to correctly track the sole dependency on the data output. Unless we are in pkgsStatic, there is not really an advantage in the binary being relocatable for us.
