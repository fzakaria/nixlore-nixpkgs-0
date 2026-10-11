From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio: package abandoned by upstream
Date: Sun, 11 Oct 2026 12:28:30 +0000
Message-ID: <490996.c6109021502@nixpkgs.nixlore.dev>
In-Reply-To: <490996@nixpkgs.nixlore.dev>
References: <490996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490996#issuecomment-6109021502
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, for gitea it's (AFAIK) only that they for some reason use "minio" as name for their object storage option instead of something more generic: https://docs.gitea.com/administration/config-cheat-sheet/#minio-storage-configuration-storage_minio

But i don't think that option is limited to minio and can also be used with other s3 compatible APIs.
