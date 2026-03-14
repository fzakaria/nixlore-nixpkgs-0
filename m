From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Sat, 14 Mar 2026 19:20:19 +0000
Message-ID: <498033.c4061190405@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-4061190405
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with `maui-android` templates are not being picked up (e.g. `dotnet new maui` fails), but I think this can be punted to future updates. Restricting templates installation to Nix only makes sense when there's an easy way to add them. And I am not sure if there's a way to tell `dotnet` to read templates from multiple locations. GPT-5.4 thinks best option is to  link/move/copy templates from `packs/.Templates.*` folder(s) to `templates/<sdk-version>/`.
