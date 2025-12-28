From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv{,-unwrapped,Scripts}: move to by-name
Date: Sun, 28 Dec 2025 09:54:46 +0000
Message-ID: <474601.r3614600263@nixpkgs.nixlore.dev>
In-Reply-To: <474601@nixpkgs.nixlore.dev>
References: <474601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474601#pullrequestreview-3614600263
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       error: attribute 'wrapper' missing
       at /path/to/my/nix-config/default.nix:226:43:
          225|    environment.systemPackages = [
          226|      (pkgs.mpv-unwrapped.wrapper {
             |                          ^
          227|        scripts = [
```


the patch itself works and looks good to me aside from the other PR feedback, however this is the error mpv users are going to see after this is merged. it would be very good to find a way to present a more informative message, if not a graceful upgrade path that simply warns the old attributes are deprecated (ala `aliases.nix`).
