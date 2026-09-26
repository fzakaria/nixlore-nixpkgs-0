From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/servarr: disable dotnet diagnostic port
Date: Sat, 26 Sep 2026 18:21:28 +0000
Message-ID: <547611.c5848698688@nixpkgs.nixlore.dev>
In-Reply-To: <547611@nixpkgs.nixlore.dev>
References: <547611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547611#issuecomment-5848698688
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for taking to long to get back to this, I have been really busy and this specific PR hasn't been a priority for me :sweat_smile: 

> this also disables the debugger transport and profiler startup load

@connor-grady I can't find this in the documentation I linked, where did you see it? Searching for "profiler" in the page doesn't yield any results

> I'm curious if it would be worth adding this to the servarr `settings-options.nix` instead of writing the same option and comment in 6 files.

It would be cleaner to avoid repeating, but I don't think it fits the purpose of the file or the functions sadly. For instance, `mkServarrSettingsEnvVars` has `settings` in the name, which implies it only converts the settings to env vars. I think it would be unintuitive if it returned additional env vars too.


Let me know your opinion
