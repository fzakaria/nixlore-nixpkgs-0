From: "yechielw" <yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: fix wordlists not available in file picker
Date: Thu, 05 Feb 2026 08:37:10 +0000
Message-ID: <486993.c3851898838@nixpkgs.nixlore.dev>
In-Reply-To: <486993@nixpkgs.nixlore.dev>
References: <486993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486993#issuecomment-3851898838
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think hardcoding spesific dirs is a bit arbitrarry. wouldnt it be better to expose an empty by default attr like `wordlistDirs ? []` ?
