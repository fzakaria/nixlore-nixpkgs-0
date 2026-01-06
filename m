From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbit-manage: init at 4.6.5
Date: Tue, 06 Jan 2026 07:51:51 +0000
Message-ID: <466747.c3713560976@nixpkgs.nixlore.dev>
In-Reply-To: <466747@nixpkgs.nixlore.dev>
References: <466747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466747#issuecomment-3713560976
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! Only point remaining is this one imo: https://github.com/NixOS/nixpkgs/pull/466747#discussion_r2661682290. I'd prefer not using `dontCheckRuntimeDeps = true;` as the error it creates is correct. By turning it off completely we might miss other errors now or in the future. Some alternatives are mentioned in the referenced comment.
