From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: allow to specify http_external_url for http_file_share module
Date: Wed, 10 Sep 2025 20:13:59 +0000
Message-ID: <440660.c3276364976@nixpkgs.nixlore.dev>
In-Reply-To: <440660@nixpkgs.nixlore.dev>
References: <440660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440660#issuecomment-3276364976
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that `http_file_share` will inherit this config from the global configuration, so it's unnecessary to have it here.
