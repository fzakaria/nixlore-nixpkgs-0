From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graylog-6.3: init at 6.3.10
Date: Sat, 14 Mar 2026 21:48:46 +0000
Message-ID: <499866.r3949307918@nixpkgs.nixlore.dev>
In-Reply-To: <499866@nixpkgs.nixlore.dev>
References: <499866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499866#pullrequestreview-3949307918
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks mostly good, but I'd like to get feedback from others if it's okay to remove 6.1 this quickly. Yes, it's EOL, but users don't have a warning window to migrate and will get an eval failure immediately.

Also, I think this deserves an entry in the release notes.
