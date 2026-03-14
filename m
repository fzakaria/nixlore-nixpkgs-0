From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graylog-6.3: init at 6.3.10
Date: Sat, 14 Mar 2026 23:10:41 +0000
Message-ID: <499866.c4061637882@nixpkgs.nixlore.dev>
In-Reply-To: <499866@nixpkgs.nixlore.dev>
References: <499866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499866#issuecomment-4061637882
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks mostly good, but I'd like to get feedback from others if it's okay to remove 6.1 this quickly. Yes, it's EOL, but users don't have a warning window to migrate and will get an eval failure immediately.
> 
> Also, I think this deserves an entry in the release notes.

this is mostly for 25.11. I tried to maintain the compatibility with the previous implementation. For 26.05/unstable I will make a PR for Graylog-7.0  with the breaking changes (see tracking issue #499333) - this will require the entry ((-; in the release notes. 

entry in the release notes is a part of #500165
