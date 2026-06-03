From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Wed, 03 Jun 2026 20:20:36 +0000
Message-ID: <514056.c4616382653@nixpkgs.nixlore.dev>
In-Reply-To: <514056@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#issuecomment-4616382653
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you update the PR title so it matches the updated state of the PR?

* * *

And also noting that this package update addresses the following upstream advisories:

### GStreamer 1.28.2



ID | Summary |  
-- | -- | --
GStreamer-SA-2026-0023 | Denial of service in SRT/WebVTT parser | [Details](https://gstreamer.freedesktop.org/security/sa-2026-0023.html)
GStreamer-SA-2026-0022 / CVE-2026-39043 | Heap buffer overflow in Matroska demuxer | [Details](https://gstreamer.freedesktop.org/security/sa-2026-0022.html)
GStreamer-SA-2026-0021 / CVE-2026-39044 | Integer overflow in WAV parser cue handling | [Details](https://gstreamer.freedesktop.org/security/sa-2026-0021.html)
GStreamer-SA-2026-0020 | Assertion failures in FLV demuxer on corrupted streams | [Details](https://gstreamer.freedesktop.org/security/sa-2026-0020.html)
GStreamer-SA-2026-0019 | NULL-pointer dereferences in mDVDsub subtitle parser | [Details](https://gstreamer.freedesktop.org/security/sa-2026-0019.html)
GStreamer-SA-2026-0018 / CVE-2026-46469, CVE-2026-46470, CVE-2026-46472 | MOV/MP4 demuxer audio channel parsing vulnerabilities | [Details](https://gstreamer.freedesktop.org/security/sa-2026-0018.html)
GStreamer-SA-2026-0017 | Integer overflow in H.266/VVC parser leading to stack overflow | [Details](https://gstreamer.freedesktop.org/security/sa-2026-0017.html)
GStreamer-SA-2026-0016 / CVE-2026-5056 / ZDI-CAN-29392 | Integer overflows and out-of-bounds access in MOV/MP4 demuxer | [Details](https://gstreamer.freedesktop.org/security/sa-2026-0016.html)
GStreamer-SA-2026-0015 / (CVE pending) | Integer overflows in JPEG 2000 decimator | [Details](https://gstreamer.freedesktop.org/security/sa-2026-0015.html)
GStreamer-SA-2026-0014 | Integer overflow in AV1 LEB128 parser | [Details](https://gstreamer.freedesktop.org/security/sa-2026-0014.html)
GStreamer-SA-2026-0013 | H.264 video parser NULL pointer dereference when freeing SPS/MVC data | [Details](https://gstreamer.freedesktop.org/security/sa-2026-0013.html)


* * *

### GStreamer 1.28.3

In addition, the update to 1.28.3 addresses the following upstream advisories:


ID | Summary |  
-- | -- | --
GStreamer-SA-2026-0029 | Bounds check errors in MXF VANC packet handling  | [Details](https://gstreamer.freedesktop.org/security/sa-2026-0029.html)
GStreamer-SA-2026-0028 | Use-after-free in GStreamer core buffer value deserialization  | [Details](https://gstreamer.freedesktop.org/security/sa-2026-0028.html)
GStreamer-SA-2026-0027 / (CVE pending) | Out-of-bounds read in MXF demuxer temporal offset check  | [Details](https://gstreamer.freedesktop.org/security/sa-2026-0027.html)
GStreamer-SA-2026-0026 | Out-of-bounds write in H.266/VVC parser when parsing PPS tile slices  | [Details](https://gstreamer.freedesktop.org/security/sa-2026-0026.html)
GStreamer-SA-2026-0025 | Insufficient validation in MOV/MP4 demuxer uncompressed video handling  | [Details](https://gstreamer.freedesktop.org/security/sa-2026-0025.html)
GStreamer-SA-2026-0024 | Out-of-bounds reads in MPEG PS PES header parsing  | [Details](https://gstreamer.freedesktop.org/security/sa-2026-0024.html)

* * *

See: https://gstreamer.freedesktop.org/security/
