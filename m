From: "puppe" <puppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.11] direnv: build failure on darwin due to test-fish failure
Date: Mon, 04 May 2026 17:44:19 +0000
Message-ID: <507531.c4373171819@nixpkgs.nixlore.dev>
In-Reply-To: <507531@nixpkgs.nixlore.dev>
References: <507531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507531#issuecomment-4373171819
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `jj bisect run …` to find the first “bad” commit on the nixpkgs-25.11-darwin branch: 8b0b82d9f1c81e8f175fd4215d61ec847ddd055c. The last “good” commit is 9b8e6819224551756919099c1fce6e347f5a3803.
