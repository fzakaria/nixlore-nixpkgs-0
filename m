From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior2: fix build with cmake>=4
Date: Thu, 09 Oct 2025 17:39:55 +0000
Message-ID: <450177.c3386901412@nixpkgs.nixlore.dev>
In-Reply-To: <450177@nixpkgs.nixlore.dev>
References: <450177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450177#issuecomment-3386901412
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cmake_minimum_required would need to be adjusted in all files for it to work.

Thanks! (I wondered why it didn't work for me after changing the entry in the root file -- didn't think of the possibility to have it more than once. Why would anyone have that directive more than once in a repo though?)
