From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libxml2: 2.14.6 -> 2.15.0
Date: Mon, 22 Sep 2025 04:31:12 +0000
Message-ID: <444599.c3316729953@nixpkgs.nixlore.dev>
In-Reply-To: <444599@nixpkgs.nixlore.dev>
References: <444599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444599#issuecomment-3316729953
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reminder, I see there are 2 new CVEs that probably need backporting to `libxml2_13`, I'll check it out this week. I don't mind maintaining it during the upcoming 25.11 release, but I understand at most only tens of packages use it, and most of them (if not all) can use a vulnerable vedored libxml2 library.

I'll leave the libxml >=2.14 up to you, I don't have capacity to take new bigger responsibilities in the near future.
