From: "httpdev" <httpdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve(-studio): install/fix auxillary applications and udev rules
Date: Thu, 16 Apr 2026 09:25:39 +0000
Message-ID: <508039.c4258880417@nixpkgs.nixlore.dev>
In-Reply-To: <508039@nixpkgs.nixlore.dev>
References: <508039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508039#issuecomment-4258880417
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, great work, but I am a little confused. I have authored pull request #370719 which fixes all of these issues and adds more features such as python scripting support. I has been sitting in the queue for over a year with no progress. This seems like unnecessary redundant work and I would love to know how to avoid this in the future.

This PR still might have some issues with the other supporting applications. Some of them (such as the RAW player) come with their own library versions and need a different LD_LIBRARY_PATH, as described in my PR.

@amarshall @jshcmpbll @XBagon @orivej @flexiondotorg
