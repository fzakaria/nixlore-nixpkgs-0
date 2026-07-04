From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calendar-cli: fix build on darwin
Date: Sat, 04 Jul 2026 17:14:37 +0000
Message-ID: <497560.c4883189536@nixpkgs.nixlore.dev>
In-Reply-To: <497560@nixpkgs.nixlore.dev>
References: <497560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497560#issuecomment-4883189536
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused too ((-; on my Mac I got different issue:  ` > E   ImportError: cannot import name 'XandikosBackend' from 'xandikos.web'`

but:  `err_no = 21, filename = '//.config//caldav/calendar.conf', winerror = None`, The builder afaik cannot create files/dirs in / during build?
