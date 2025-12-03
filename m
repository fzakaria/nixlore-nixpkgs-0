From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: 0.14.0 -> 0.14.1
Date: Wed, 03 Dec 2025 17:33:06 +0000
Message-ID: <467536.c3607999112@nixpkgs.nixlore.dev>
In-Reply-To: <467536@nixpkgs.nixlore.dev>
References: <467536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467536#issuecomment-3607999112
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One test is failing:
```
💨 1982 / 3081
❌ issue-7257-break-tags-show-par-none (tests/suite/pdftags/break.typ:29)
  not emitted
    Hint: 6:3-6:6 set `RUST_BACKTRACE` to `1` or `full` to capture a backtrace (tests/suite/pdftags/break.typ:33)
💨 1983 / 3081
💨 1983 / 3081
```
