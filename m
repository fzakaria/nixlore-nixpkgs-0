From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: servo
Date: Thu, 04 Sep 2025 16:12:46 +0000
Message-ID: <439547.c3254458955@nixpkgs.nixlore.dev>
In-Reply-To: <439547@nixpkgs.nixlore.dev>
References: <439547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439547#issuecomment-3254458955
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, `build.rs` also seems to be capable of [building mozjs itself](https://github.com/servo/mozjs/blob/6a966a78b63395fdd5755553d0c0ce79ef26f9e1/mozjs-sys/build.rs#L149) by [shelling out to make](https://github.com/servo/mozjs/blob/6a966a78b63395fdd5755553d0c0ce79ef26f9e1/mozjs-sys/build.rs#L171-L174). That might make quick packaging experiments extremely costly though.
