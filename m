From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: add p7zip as dependency to allow Unity Hub to extract Windows Build Support
Date: Thu, 02 Apr 2026 04:56:21 +0000
Message-ID: <500431.c4174646248@nixpkgs.nixlore.dev>
In-Reply-To: <500431@nixpkgs.nixlore.dev>
References: <500431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500431#issuecomment-4174646248
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough, I'm ok with adding it back for now at least, since there isn't any real downside to users not using the old versions. Do we want to move the p7zip? and would it be worth splitting the commit into two, with the 2019 deps as a revert of the commit that removed it? not really an exact revert, prob just mention
