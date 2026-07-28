From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjabrain-bot: fix mvnHash
Date: Tue, 28 Jul 2026 16:39:35 +0000
Message-ID: <546512.c5107010966@nixpkgs.nixlore.dev>
In-Reply-To: <546512@nixpkgs.nixlore.dev>
References: <546512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546512#issuecomment-5107010966
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This keeps happening to ninjabrain-bot, maven doesnt have the concept of lockfiles, and it's surprisingly common for libraries to push different files with the same version, or using or even only having SNAPSHOT versions available, which just download the newest version.
