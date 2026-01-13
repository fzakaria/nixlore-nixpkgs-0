From: "mb-dbc-dk" <mb-dbc-dk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.gitpython: 3.1.45 -> 3.1.46
Date: Tue, 13 Jan 2026 07:06:19 +0000
Message-ID: <477177.c3742377325@nixpkgs.nixlore.dev>
In-Reply-To: <477177@nixpkgs.nixlore.dev>
References: <477177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477177#issuecomment-3742377325
X-GitHub-Login: mb-dbc-dk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me - the critical patch is
https://github.com/gitpython-developers/GitPython/commit/74ff8e5e1cb814fbf3b916111d7181bd6e3f3906 (Support index format v3).
In 25.11 the git supplied produces v3 indexes, which requires 3.1.46 to read them. So backport to 25.11 should be considered too.
