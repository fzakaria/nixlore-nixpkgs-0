From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.crowdanki: init at 0.9.6
Date: Fri, 09 Oct 2026 19:01:41 +0000
Message-ID: <567116.c6087387501@nixpkgs.nixlore.dev>
In-Reply-To: <567116@nixpkgs.nixlore.dev>
References: <567116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567116#issuecomment-6087387501
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't use `withConfig` for `snapshot_path` because it's not in [config.json](https://github.com/Stvad/CrowdAnki/blob/861eb9110ad84f0fe4a3d24bdd02343c8b9b9158/crowd_anki/config.json) upstream.
> 
> Do you think a PR there is the right move?

I tested with `ankiAddons.crowdanki.withConfig { config = { snapshot_path = "/home/june/Downloads/temp"; }; })`, and it worked fine.
