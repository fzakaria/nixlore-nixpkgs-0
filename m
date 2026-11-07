From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanuparr: init at 2.10.12
Date: Sat, 07 Nov 2026 08:52:00 +0000
Message-ID: <561246.c6704714667@nixpkgs.nixlore.dev>
In-Reply-To: <561246@nixpkgs.nixlore.dev>
References: <561246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561246#issuecomment-6704714667
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tebriel I had the thought to take another look at what you asked about updating the packages. turns out I was very wrong, the sub packages update like every 3-9 months, seemingly whenever something breaks with qbittorrent. So I've added a custom update script so we can actually properly update those dependencies. 

took the chance to bump to 2.10.12 as well. @vicgeentor if you'd like to give this new version a test on your end?
