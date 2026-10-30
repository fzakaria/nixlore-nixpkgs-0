From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.4.2 -> 1.4.4
Date: Fri, 30 Oct 2026 19:39:04 +0000
Message-ID: <577354.c6531931729@nixpkgs.nixlore.dev>
In-Reply-To: <577354@nixpkgs.nixlore.dev>
References: <577354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577354#issuecomment-6531931729
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On convertx I got the same hash for some reason (added an `x` to invalidate prior hash)

https://github.com/user-attachments/assets/3f21d5ba-641c-4203-8396-b087ab42b939

It's a test failure

https://github.com/user-attachments/assets/655471a1-24a7-4b3f-b6ba-a0a2cd7fccd2

---

https://github.com/user-attachments/assets/3bd81787-d877-416a-b53b-3fcdfec6a881

https://github.com/user-attachments/assets/421a11e7-136e-4d01-8915-4b52947a6138

With the old node modules FOD it seemed to build ok

https://github.com/user-attachments/assets/b93a3144-ecd4-482c-84c1-21fbeecef3da

---

Because we dont have a standardized fetcher for bun it'd be a fairly manual approach to updating all the hashes, since it's backwards compatible I'm open to merging this and leaving it as-is.
We can either just leave it until we need to actually update them for package updates or we could do a separate PR to update the FODs.

Just having the bun update is probably easier to backport onto stable. I'll leave this comment here until tomorrow. If there's no strong opposition I'll look to merge and backport
