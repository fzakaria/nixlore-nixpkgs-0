From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux_6_12
Date: Sat, 21 Feb 2026 14:27:51 +0000
Message-ID: <492672.c3938874097@nixpkgs.nixlore.dev>
In-Reply-To: <492672@nixpkgs.nixlore.dev>
References: <492672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492672#issuecomment-3938874097
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given how

> if (p->sched_class == &stop_sched_class)

is guarded by the exact same preprocessor if in the codebase, isn't this an upstream bug? 🤔
