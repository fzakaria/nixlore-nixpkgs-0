From: "marcg03" <marcg03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.crowdanki: init at 0.9.6
Date: Fri, 09 Oct 2026 10:54:10 +0000
Message-ID: <567116.c6079453494@nixpkgs.nixlore.dev>
In-Reply-To: <567116@nixpkgs.nixlore.dev>
References: <567116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567116#issuecomment-6079453494
X-GitHub-Login: marcg03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback!

I couldn't use `withConfig` for `snapshot_path` because it's not in [config.json](https://github.com/Stvad/CrowdAnki/blob/861eb9110ad84f0fe4a3d24bdd02343c8b9b9158/crowd_anki/config.json) upstream.

Do you think a PR there is the right move?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567116`
Commit: `2828af179fb18b659a4faa699b918db304fab3b4`

---
### `x86_64-linux`

  ✅ 1 package built:

- ankiAddons.crowdanki
