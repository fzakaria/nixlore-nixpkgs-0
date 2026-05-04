From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kapow: 1.5.10 -> 1.7.0
Date: Mon, 04 May 2026 19:06:56 +0000
Message-ID: <514157.r4222727705@nixpkgs.nixlore.dev>
In-Reply-To: <514157@nixpkgs.nixlore.dev>
References: <514157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514157#pullrequestreview-4222727705
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

changelog: https://github.com/gottcode/kapow/blob/main/ChangeLog
diff: https://github.com/gottcode/kapow/compare/v1.5.10...v1.7.0

It's always preferred to separate each logical step into each own commit. So splitting the update and adoption of the package should be done.
https://github.com/NixOS/nixpkgs/blob/6713d4ccf3c531f18e793f5ccb6b17ec67a43fd9/CONTRIBUTING.md?plain=1#L519-L522
You may also replace `sha256` with `hash`, as it is a bit more modern but this is not required. Other than that, works, LGTM.

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
