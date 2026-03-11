From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.1.0 -> 8.2.0
Date: Wed, 11 Mar 2026 22:27:53 +0000
Message-ID: <499052.c4042644217@nixpkgs.nixlore.dev>
In-Reply-To: <499052@nixpkgs.nixlore.dev>
References: <499052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499052#issuecomment-4042644217
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same crypto issue as in #498655.

> Update: I can confirm that boring v5.0.2 is the issue, using the parent commit of https://github.com/signalapp/libsignal/commit/38514bdc8acaaffbccd5c96515c68deb2019abe0 works fine. So the issue should be here: https://github.com/signalapp/boring/commit/2c157897feea0c54f5eca93407a157fa90703b5f.
