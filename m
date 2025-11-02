From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidraw: 1.3.2 -> 1.4.1
Date: Sun, 02 Nov 2025 11:24:58 +0000
Message-ID: <451032.c3477881825@nixpkgs.nixlore.dev>
In-Reply-To: <451032@nixpkgs.nixlore.dev>
References: <451032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451032#issuecomment-3477881825
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchSubmodules` needs to be true (`rawler` became a submodule).
But looking a bit into it, maybe it's better to ignore my comment on the 1.4.3 update. I see that from version 1.4.2 Rust 1.90 is required, which is still in staging. So I think there are 2 options; either keep it at 1.4.1 and wait till Rust 1.90 hits master, or rebase to staging.
I am leaning towards the first option, but not sure what is best in this situation.
