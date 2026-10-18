From: "ozturkkl" <ozturkkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-control: ignore GitHub pre-releases in updateScript
Date: Sun, 18 Oct 2026 19:30:30 +0000
Message-ID: <575719.c6254181750@nixpkgs.nixlore.dev>
In-Reply-To: <575719@nixpkgs.nixlore.dev>
References: <575719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575719#issuecomment-6254181750
X-GitHub-Login: ozturkkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien small follow-up to #538276 if you have a moment: r-ryantm keeps proposing upstream pre-releases (#575687) because nix-update's default ATOM feed doesn't expose the pre-release flag. This switches the updateScript to the releases API. Once approved I can merge it via the merge bot.
