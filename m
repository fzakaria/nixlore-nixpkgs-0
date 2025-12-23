From: "skissue" <skissue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 126 -> 127
Date: Tue, 23 Dec 2025 21:07:34 +0000
Message-ID: <473068.c3687967484@nixpkgs.nixlore.dev>
In-Reply-To: <473068@nixpkgs.nixlore.dev>
References: <473068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473068#issuecomment-3687967484
X-GitHub-Login: skissue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I was able to compile `hyprpolkitagent` with an overridden `polkit` input. With it running instead of `polkit-kde-authentication-agent-1`, `pkexec` works :tada:.

Remaining issues:
1. How to handle packages that directly reference the old SUID wrapper?
2. `polkit-agent-helper.socket` is not autostarting (at least on my system). Not sure if this is an issue with not rebuilding everything, or a problem with the unit files.
