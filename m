From: "JimmyCabbage" <JimmyCabbage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R: help() doesn't work without manually setting pager
Date: Tue, 13 Oct 2026 22:29:45 +0000
Message-ID: <573778.c6156588230@nixpkgs.nixlore.dev>
In-Reply-To: <573778@nixpkgs.nixlore.dev>
References: <573778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573778#issuecomment-6156588230
X-GitHub-Login: JimmyCabbage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this may be because I did not have the `PAGER` environment variable set and the default `etc/Renviron` sets `PAGER` to the `false` program instead of a more sane default?

Relevant snippet:
```
...
## Default pager
PAGER=${PAGER-'false'}
...
```
