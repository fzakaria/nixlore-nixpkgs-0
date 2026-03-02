From: "ZenithalHourlyRate" <ZenithalHourlyRate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mill: mysterious `?` directory created in project root
Date: Mon, 02 Mar 2026 12:41:44 +0000
Message-ID: <495796.c3984168053@nixpkgs.nixlore.dev>
In-Reply-To: <495796@nixpkgs.nixlore.dev>
References: <495796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495796#issuecomment-3984168053
X-GitHub-Login: ZenithalHourlyRate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some debugging (and private messages with the issue author), setting `XDG_CACHE_HOME` could mitigate this issue.

Possibly related to https://github.com/com-lihaoyi/mill/blob/69a8c82ef6e194dd39086a87db471f073474b4eb/libs/javalib/src/mill/javalib/CoursierConfigModule.scala#L21-L23 (https://github.com/com-lihaoyi/mill/pull/5793)
