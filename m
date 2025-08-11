From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Supporting AWS ECR registries with OCI Containers registry login
Date: Mon, 11 Aug 2025 17:49:31 +0000
Message-ID: <432652.c3176108086@nixpkgs.nixlore.dev>
In-Reply-To: <432652@nixpkgs.nixlore.dev>
References: <432652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432652#issuecomment-3176108086
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

loginCommand mutually exclusive with other options?

@philipmw Perhaps instead of logging to ecr via cli you could use configure docker to use `docker-ecr-credential-helper`
