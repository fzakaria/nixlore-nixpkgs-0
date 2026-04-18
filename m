From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: reduce attrset merges in type constructors
Date: Sat, 18 Apr 2026 10:33:43 +0000
Message-ID: <510111.r4134187514@nixpkgs.nixlore.dev>
In-Reply-To: <510111@nixpkgs.nixlore.dev>
References: <510111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510111#pullrequestreview-4134187514
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not opposed to this change. 

creating custom types should be properly documented before we change the code.
This might weaken the interface around type functors.

Also note that i got an incomming change for removing wrapped. #510713  (after 26.05 branch off)
