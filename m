From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-desktop: 1.7.15 -> 1.7.21, use electron 41
Date: Sat, 14 Mar 2026 22:39:27 +0000
Message-ID: <499911.c4061574889@nixpkgs.nixlore.dev>
In-Reply-To: <499911@nixpkgs.nixlore.dev>
References: <499911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499911#issuecomment-4061574889
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails, tries to download stuff during the main build:

```
$ wasm-pack build --target bundler --no-pack
Error fetching release: getaddrinfo EAI_AGAIN github.com
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error Command failed.
Exit code: 1
