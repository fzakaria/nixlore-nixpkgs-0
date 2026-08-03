From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome: request to join team
Date: Mon, 03 Aug 2026 14:04:10 +0000
Message-ID: <548725.c5167389370@nixpkgs.nixlore.dev>
In-Reply-To: <548725@nixpkgs.nixlore.dev>
References: <548725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548725#issuecomment-5167389370
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@thunze](https://github.com/thunze) might also be interested, as they did a bunch of GNOME maintenance work lately.

Yup, I'd also be interested!

> Feel free to add yourself to teams-list, I can add you to the team afterwards.

@jtojnar The GNOME team is a [synced GitHub team](https://github.com/NixOS/nixpkgs/tree/d3cb0dda32c1f61eaa1ecfc57c14511bfedc18ad/maintainers#synced-github-teams), so the process of adding a member works the other way around AIUI.

From `team-list.nix`:

```nix
gnome = {
  github = "gnome";
  enableFeatureFreezePing = true;
};
```
