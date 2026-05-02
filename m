From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc16, gccgo16, gfortran16, gnat16: init at 16.1.0
Date: Sat, 02 May 2026 08:53:33 +0000
Message-ID: <515185.c4363448367@nixpkgs.nixlore.dev>
In-Reply-To: <515185@nixpkgs.nixlore.dev>
References: <515185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515185#issuecomment-4363448367
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, we may actually need to do something about `gnat16Packages.gnatprove`, see the ci. Do we just mark it as broken on `gnat16` for now, so it avoids evaluation?
