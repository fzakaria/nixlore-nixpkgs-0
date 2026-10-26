From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 26 Oct 2026 18:12:56 +0000
Message-ID: <567960.c6423807212@nixpkgs.nixlore.dev>
In-Reply-To: <567960@nixpkgs.nixlore.dev>
References: <567960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567960#issuecomment-6423807212
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe https://github.com/NixOS/nixpkgs/pull/570263 should be included in 26.11, especially in the context of eMudhra certs potentially being picked by the library by default on Darwin.

It's not really BREAKING, but there are some behavioral changes, and it's a core crypto package, so I'm asking for release approval.
