From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] various: migrate to finalAttrs pattern
Date: Tue, 02 Jun 2026 21:55:03 +0000
Message-ID: <524874.c4607318375@nixpkgs.nixlore.dev>
In-Reply-To: <524874@nixpkgs.nixlore.dev>
References: <524874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524874#issuecomment-4607318375
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guylamar2006

I agree with all feedback posted here, just small additions:

1. You can setup hooks for your ai agents to add Asstisted-by trails, see how I did it for [claude](github.com/qweered/hyprnixos/blob/main/modules/home/programs/ai/claude-code.nix) and [codex](github.com/qweered/hyprnixos/blob/main/modules/home/programs/ai/codex.nix)

2. Keep your `various` prs under 10 commits to make them reviewable

3. Participate in communication with reviewers of your prs, don't just force push fixes

4. Use pr template exactly, e.g. in this pr you forget to click `Fits CONTRIBUTING.md`

As previously pointed, you likely will be banned soon if you don't implement changes to your behaviour, though I appreciate your drive for modernization of Nixpkgs, just make sure it follows all our policies
