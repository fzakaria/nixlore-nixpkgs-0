From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-telephony-service: 0.6.1 -> 0.6.2
Date: Fri, 05 Dec 2025 17:59:57 +0000
Message-ID: <467678.r3545802803@nixpkgs.nixlore.dev>
In-Reply-To: <467678@nixpkgs.nixlore.dev>
References: <467678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467678#pullrequestreview-3545802803
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467678`
Commit: `ad3beebf7cb9da9c0ecb75b4937ab83bbb80b806`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-telephony-service
- nixpkgs-manual

---

`lomiri.lomiri-telephony-service.passthru.tests` passes. `lomiri.lomiri.passthru.tests` wants me to build libreoffice, and I'm not going to do that rn, but I don't think this bump would affect the DE experience (Calls app still isn't packaged, and I don't have NixOS hardware that can receive phone calls / SMS messages).

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
