From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: update dotlambda's email and name
Date: Thu, 23 Jul 2026 12:06:52 +0000
Message-ID: <489634.c5058186146@nixpkgs.nixlore.dev>
In-Reply-To: <489634@nixpkgs.nixlore.dev>
References: <489634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489634#issuecomment-5058186146
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing to note is this also seems to make the search.nixos.org sidebar excessively wide even with it's existing truncation.

Something that doesn't match
https://github.com/user-attachments/assets/a67fe350-c188-4b56-af15-0f003bb9ef9c

Something that does
https://github.com/user-attachments/assets/0b4ef251-361e-48e8-9fc1-e70bd111f6d9
https://github.com/user-attachments/assets/183320c0-b540-48d3-9831-f91c4cb6bee1

---

Some options that came to mind:

* Change to truncate earlier than it does currently. It seems like it allows extra length for maintainer names, it cuts off "GNU Affero General Public License v3.0 or later" usually.
* add the text as part of an email alias, may platforms support `+` so `normal+extra@domain.whatever`.
* Remove the text from what appears in search.nixos.org and have as a comment instead.
* Or if it no longer does anything it may be worth removing entirely?
