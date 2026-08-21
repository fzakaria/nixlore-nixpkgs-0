From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: bound a single retry attempt separately from the total budget
Date: Fri, 21 Aug 2026 16:48:36 +0000
Message-ID: <554716.c5372729465@nixpkgs.nixlore.dev>
In-Reply-To: <554716@nixpkgs.nixlore.dev>
References: <554716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554716#issuecomment-5372729465
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this do anything on top of what https://github.com/NixOS/nixpkgs/pull/551321 already does?

If not, I'd prefer the latter since it implements this straight into `retry()` rather than having the job on the caller side.
