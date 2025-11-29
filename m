From: "steven-michaud" <steven-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Sat, 29 Nov 2025 20:37:47 +0000
Message-ID: <453372.c3591923981@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3591923981
X-GitHub-Login: steven-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also your search shows x86 systems too, so it seems this is not aarch64 specific.

Oops. I've fixed that in the following two searches:

Broad search:

https://crash-stats.mozilla.org/search/?modules_in_stack=~libgallium&crashing_thread_name=Renderer&platform_pretty_version=~NixOS&cpu_arch=arm64&date=%3E%3D2025-05-29T20%3A36%3A00.000Z&date=%3C2025-11-29T20%3A36%3A00.000Z&_facets=signature&_facets=platform_version&_facets=platform_pretty_version&_facets=proto_signature&_sort=-platform_pretty_version&_sort=-date&_columns=date&_columns=signature&_columns=product&_columns=version&_columns=build_id&_columns=platform_pretty_version#facet-platform_pretty_version

Narrow search:

https://crash-stats.mozilla.org/search/?modules_in_stack=~libgallium&crashing_thread_name=Renderer&platform_pretty_version=~NixOS&proto_signature=~webrender%3A%3Adevice%3A%3Agl%3A%3ADevice%3A%3Aupload_texture_immediate&cpu_arch=arm64&date=%3E%3D2025-05-29T20%3A37%3A00.000Z&date=%3C2025-11-29T20%3A37%3A00.000Z&_facets=signature&_facets=platform_version&_facets=platform_pretty_version&_facets=proto_signature&_sort=-platform_pretty_version&_sort=-date&_columns=date&_columns=signature&_columns=product&_columns=version&_columns=build_id&_columns=platform_pretty_version#facet-platform_pretty_version
