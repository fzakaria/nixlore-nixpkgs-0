From: "mhutter" <mhutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnissa-horizon-client: Use correct hash format in update script
Date: Mon, 16 Nov 2026 08:01:39 +0000
Message-ID: <588922.c6910801097@nixpkgs.nixlore.dev>
In-Reply-To: <588922@nixpkgs.nixlore.dev>
References: <588922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588922#issuecomment-6910801097
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@muscaln can you verify it works as expected? You have to change the `version` field to something else for testing, otherwise the URL and hash won't be updated.
