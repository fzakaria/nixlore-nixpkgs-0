From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tengine: drop
Date: Mon, 03 Aug 2026 23:31:44 +0000
Message-ID: <548850.c5172838949@nixpkgs.nixlore.dev>
In-Reply-To: <548850@nixpkgs.nixlore.dev>
References: <548850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548850#issuecomment-5172838949
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware of that like i mentioned. But i must say i wouldn't want to subject unsuspecting users to another situation (which IMHO seems highly likely would happen again) where extremely insecure and outdated software is shipped via nixpkgs. Some of those CVEs are now months(!) old and they were reported quite widely. So now having an RC seems to me like too little too late.

Also, `services.nginx.package` isn't going away if anyone actually wants to run it. But i must say i do think nixpkgs has a responsibitly towards it's users to filter at least a tiny little bit what is available via the official repo and what isn't.
