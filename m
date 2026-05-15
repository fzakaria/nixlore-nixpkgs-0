From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.alphaess: ini at 0.7.3
Date: Fri, 15 May 2026 13:19:09 +0000
Message-ID: <476619.rc3248433384@nixpkgs.nixlore.dev>
In-Reply-To: <476619.patch.86c5c2375573@nixpkgs.nixlore.dev>
References: <476619@nixpkgs.nixlore.dev> <476619.patch.86c5c2375573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476619#discussion_r3248433384
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/alphaess/default.nix b/pkgs/servers/home-assistant/custom-components/alphaess/default.nix

package.nix, not default.nix

```
nix-repl> home-assistant-custom-components.alphaess
{
  default = «derivation /nix/store/ldl5psynmid9bw4xyj0jfc9b86mq2mwi-python3.14-CharlesGillanders-alphaess-0.7.3.drv»;
}
```

@SuperSandro2000 please take a closer look, build the thing, etc.
