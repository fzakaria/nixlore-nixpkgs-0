From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: mark as broken on Darwin
Date: Fri, 02 Oct 2026 21:23:00 +0000
Message-ID: <565347.c5961691963@nixpkgs.nixlore.dev>
In-Reply-To: <565347@nixpkgs.nixlore.dev>
References: <565347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565347#issuecomment-5961691963
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I won't normally test this on darwin, but 26.10.0 did build for me. Should we still merge this or leave as-is?

I'd rather just merge the update if it fixes darwin support. I'm currently running nixpkgs-review-gha on the update PR to test it out. If it ends up failing again in the future, Hydra will catch it in the logs, which is fine by me.
