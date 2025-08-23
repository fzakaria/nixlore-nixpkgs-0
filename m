From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-script-exporter: switch to maintained fork
Date: Sat, 23 Aug 2025 04:48:52 +0000
Message-ID: <435767.c3216243942@nixpkgs.nixlore.dev>
In-Reply-To: <435767@nixpkgs.nixlore.dev>
References: <435767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435767#issuecomment-3216243942
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests seem to be passing as before now. I'll rerun nixpkgs-review-gha in a bit once more of the required jobs pass. I've fixed the configuration to use yaml, as well as augmented to add the `extraOptions` arg as is convention. The tests have been updated and pass as well. 

For anyone who takes a look at this whos better at this than me, i was wondering if its better to utilize their makefile rather than buildGoPackage? Their makefile at the moment just calls `go build`, so its effectively the same imo,.
