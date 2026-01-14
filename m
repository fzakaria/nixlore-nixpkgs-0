From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: fix Y2026 FileVersion overflow (backport dotnet/dotnet#4043)
Date: Wed, 14 Jan 2026 02:05:06 +0000
Message-ID: <479689.c3747352279@nixpkgs.nixlore.dev>
In-Reply-To: <479689@nixpkgs.nixlore.dev>
References: <479689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479689#issuecomment-3747352279
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick review and the alternative approach suggestion!

Since you're already working on the version updates and the new releases likely include this fix, I'll hold off on making changes to this PR for now.

If the version updates work out and include the fix, feel free to close this PR. Otherwise, I'm happy to refactor using fetchpatch with the upstream URLs you provided.
