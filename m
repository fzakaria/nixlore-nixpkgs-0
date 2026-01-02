From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasystray: fix gcc 15 build error
Date: Fri, 02 Jan 2026 02:39:59 +0000
Message-ID: <476003.c3704355902@nixpkgs.nixlore.dev>
In-Reply-To: <476003@nixpkgs.nixlore.dev>
References: <476003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476003#issuecomment-3704355902
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In nixpkgs it is usually good practice not to use pull request links directly with fetchpatch, since they can change unpredictably. (Though in this case it will never change since it was merged, but still).
The more appropriate solution is to use the actually merged commit as the url:
 https://github.com/christophgysin/pasystray/commit/9883809c7956471cf085ae90af4a9831c1234417.patch

You may still want to add a comment above the fetchpatch with a link to the PR.
