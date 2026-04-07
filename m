From: "daschinmoy21" <daschinmoy21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: retroshare
Date: Tue, 07 Apr 2026 13:57:46 +0000
Message-ID: <507584.c4199511569@nixpkgs.nixlore.dev>
In-Reply-To: <507584@nixpkgs.nixlore.dev>
References: <507584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507584#issuecomment-4199511569
X-GitHub-Login: daschinmoy21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to reproduce this issue. renamed the bool variable to bool_val and was able to fix the issue. 
also encountered error due to cmake and was able to fix it by bumping the min required version from 2.8 to 3.5
