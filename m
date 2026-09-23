From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Frigate: Viewer-Role User Can Access go2rtc Internal API to obtain sensitive information
Date: Wed, 23 Sep 2026 13:42:22 +0000
Message-ID: <566196.c5795937760@nixpkgs.nixlore.dev>
In-Reply-To: <566196@nixpkgs.nixlore.dev>
References: <566196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566196#issuecomment-5795937760
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixed in https://github.com/NixOS/nixpkgs/pull/541441 for unstable.
- Won't fix for 26.05, since viewer role needs to be explicitly granted. There is no open registration.
