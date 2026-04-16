From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nextcloud{31,32}.packages.apps.recognize: fix taskset command not found
Date: Thu, 16 Apr 2026 06:02:44 +0000
Message-ID: <510077.r4118615892@nixpkgs.nixlore.dev>
In-Reply-To: <510077@nixpkgs.nixlore.dev>
References: <510077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510077#pullrequestreview-4118615892
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It seems the line that has taskset in there is more thatn 4 years old, so it couldn't hurt to merge this I guess

https://github.com/nextcloud/recognize/blob/0059f5260008fd93c503bf551af889ef1235741c/lib/Classifiers/Classifier.php#L56

Reviewed-by: beardhatcode <beardhatcode@users.noreply.github.com>
