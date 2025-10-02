From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add externalPath
Date: Thu, 02 Oct 2025 18:00:47 +0000
Message-ID: <447832.c3362382355@nixpkgs.nixlore.dev>
In-Reply-To: <447832@nixpkgs.nixlore.dev>
References: <447832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447832#issuecomment-3362382355
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we add a test? If people use this for their secrets, we should probably add another test for this type. Even if its currently just a shallow wrapper around pathWith.

Please also create a release notes entry in the lib section.
