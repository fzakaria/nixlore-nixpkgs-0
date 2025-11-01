From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.05] mattermost: 10.5.12 -> 10.5.14; mattermostLatest: 10.12.1 -> 10.12.2
Date: Sat, 01 Nov 2025 07:22:24 +0000
Message-ID: <457470.c3475889618@nixpkgs.nixlore.dev>
In-Reply-To: <457470@nixpkgs.nixlore.dev>
References: <457470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457470#issuecomment-3475889618
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worst effect appears to be that a system admin can access a user's password hash and MFA token from the frontend. Normal users do not appear to be able to.
