From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] systemd: v257.9 -> v258
Date: Sun, 28 Sep 2025 12:19:08 +0000
Message-ID: <427968.c3343113292@nixpkgs.nixlore.dev>
In-Reply-To: <427968@nixpkgs.nixlore.dev>
References: <427968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427968#issuecomment-3343113292
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to build my system with this PR. Notes so far:

### `colord` has a build break in `udevCheckPhase`

```
/nix/store/jngkccy3ib1dg8pc9308aci7cz9zazw5-colord-1.4.6/lib/udev/rules.d/69-cd-sensors.rules:105 The line has no effect, ignoring.
/nix/store/jngkccy3ib1dg8pc9308aci7cz9zazw5-colord-1.4.6/lib/udev/rules.d/69-cd-sensors.rules: udev rules check failed.
```
