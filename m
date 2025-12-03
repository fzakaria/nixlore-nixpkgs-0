From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: 3.0.21 -> 3.0.22
Date: Wed, 03 Dec 2025 02:37:43 +0000
Message-ID: <444671.c3604793755@nixpkgs.nixlore.dev>
In-Reply-To: <444671@nixpkgs.nixlore.dev>
References: <444671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444671#issuecomment-3604793755
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=> rsync -av --dry-run --delete /nix/store/a0g9nlp8kp0ri38pjmg35dn36rvy4h35-vlc-3.0.21/ /nix/store/kicyyd0jzxi4nybvp1ma14ym4773lkwy-vlc-3.0.22/
sending incremental file list
deleting lib/vlc/plugins/demux/libdmxmus_plugin.so
deleting lib/vlc/plugins/demux/libdmxmus_plugin.la
include/vlc/plugins/vlc_common.h
include/vlc/plugins/vlc_fourcc.h
include/vlc/plugins/vlc_mtime.h
include/vlc/plugins/vlc_strings.h
lib/vlc/plugins/plugins.dat
lib/vlc/plugins/access/libaccess_mms_plugin.so
lib/vlc/plugins/codec/liba52_plugin.la
lib/vlc/plugins/codec/liba52_plugin.so
lib/vlc/plugins/codec/libavcodec_plugin.so
lib/vlc/plugins/codec/liblibmpeg2_plugin.la
lib/vlc/plugins/codec/liblibmpeg2_plugin.so
lib/vlc/plugins/codec/libspudec_plugin.so
lib/vlc/plugins/codec/libwebvtt_plugin.so
lib/vlc/plugins/demux/libavformat_plugin.so
lib/vlc/plugins/demux/libavi_plugin.so
lib/vlc/plugins/demux/libmp4_plugin.so
lib/vlc/plugins/demux/libps_plugin.so
lib/vlc/plugins/demux/libsubtitle_plugin.so
lib/vlc/plugins/demux/libts_plugin.so
lib/vlc/plugins/demux/libty_plugin.so
lib/vlc/plugins/gui/libqt_plugin.so
lib/vlc/plugins/meta_engine/libtaglib_plugin.so
lib/vlc/plugins/misc/libgnutls_plugin.so
lib/vlc/plugins/packetizer/libpacketizer_h264_plugin.so
lib/vlc/plugins/packetizer/libpacketizer_hevc_plugin.so
lib/vlc/plugins/video_filter/libcanvas_plugin.so
lib/vlc/plugins/video_output/libglconv_vaapi_drm_plugin.so
lib/vlc/plugins/video_output/libglconv_vaapi_wl_plugin.so
lib/vlc/plugins/video_output/libglconv_vaapi_x11_plugin.so
share/doc/vlc/libvlc/win_player.c
deleting share/locale/as/LC_MESSAGES/vlc.mo
deleting share/locale/as/LC_MESSAGES/
deleting share/locale/as/
deleting share/metainfo/org.videolan.vlc.appdata.xml
share/locale/ach/LC_MESSAGES/vlc.mo
share/locale/af/LC_MESSAGES/vlc.mo
share/locale/am/LC_MESSAGES/vlc.mo
share/locale/am_ET/LC_MESSAGES/vlc.mo
share/locale/an/LC_MESSAGES/vlc.mo
share/locale/ar/LC_MESSAGES/vlc.mo
share/locale/as_IN/
share/locale/as_IN/LC_MESSAGES/
share/locale/as_IN/LC_MESSAGES/vlc.mo
share/locale/ast/LC_MESSAGES/vlc.mo
share/locale/be/LC_MESSAGES/vlc.mo
share/locale/bg/LC_MESSAGES/vlc.mo
share/locale/bn/LC_MESSAGES/vlc.mo
share/locale/bn_IN/LC_MESSAGES/vlc.mo
share/locale/br/LC_MESSAGES/vlc.mo
share/locale/brx/LC_MESSAGES/vlc.mo
share/locale/bs/LC_MESSAGES/vlc.mo
share/locale/ca/LC_MESSAGES/vlc.mo
share/locale/ca@valencia/LC_MESSAGES/vlc.mo
share/locale/co/LC_MESSAGES/vlc.mo
share/locale/cs/LC_MESSAGES/vlc.mo
share/locale/cy/LC_MESSAGES/vlc.mo
share/locale/da/LC_MESSAGES/vlc.mo
share/locale/de/LC_MESSAGES/vlc.mo
share/locale/el/LC_MESSAGES/vlc.mo
share/locale/en_GB/LC_MESSAGES/vlc.mo
share/locale/eo/LC_MESSAGES/vlc.mo
share/locale/es/LC_MESSAGES/vlc.mo
share/locale/es_MX/LC_MESSAGES/vlc.mo
share/locale/et/LC_MESSAGES/vlc.mo
share/locale/eu/LC_MESSAGES/vlc.mo
share/locale/fa/LC_MESSAGES/vlc.mo
share/locale/ff/LC_MESSAGES/vlc.mo
share/locale/fi/LC_MESSAGES/vlc.mo
share/locale/fr/LC_MESSAGES/vlc.mo
share/locale/fur/LC_MESSAGES/vlc.mo
share/locale/fy/LC_MESSAGES/vlc.mo
share/locale/ga/LC_MESSAGES/vlc.mo
share/locale/gd/LC_MESSAGES/vlc.mo
share/locale/gl/LC_MESSAGES/vlc.mo
share/locale/gu/LC_MESSAGES/vlc.mo
share/locale/he/LC_MESSAGES/vlc.mo
share/locale/hi/LC_MESSAGES/vlc.mo
share/locale/hr/LC_MESSAGES/vlc.mo
share/locale/hu/LC_MESSAGES/vlc.mo
share/locale/hy/LC_MESSAGES/vlc.mo
share/locale/id/LC_MESSAGES/vlc.mo
share/locale/ie/LC_MESSAGES/vlc.mo
share/locale/is/LC_MESSAGES/vlc.mo
share/locale/it/LC_MESSAGES/vlc.mo
share/locale/ja/LC_MESSAGES/vlc.mo
share/locale/ka/LC_MESSAGES/vlc.mo
share/locale/kab/LC_MESSAGES/vlc.mo
share/locale/kk/LC_MESSAGES/vlc.mo
share/locale/km/LC_MESSAGES/vlc.mo
share/locale/kn/LC_MESSAGES/vlc.mo
share/locale/ko/LC_MESSAGES/vlc.mo
share/locale/ks_IN/LC_MESSAGES/vlc.mo
share/locale/ku_IQ/LC_MESSAGES/vlc.mo
share/locale/ky/LC_MESSAGES/vlc.mo
share/locale/lg/LC_MESSAGES/vlc.mo
share/locale/lt/LC_MESSAGES/vlc.mo
share/locale/lv/LC_MESSAGES/vlc.mo
share/locale/mai/LC_MESSAGES/vlc.mo
share/locale/ml/LC_MESSAGES/vlc.mo
share/locale/mn/LC_MESSAGES/vlc.mo
share/locale/mr/LC_MESSAGES/vlc.mo
share/locale/ms/LC_MESSAGES/vlc.mo
share/locale/nb/LC_MESSAGES/vlc.mo
share/locale/ne/LC_MESSAGES/vlc.mo
share/locale/nl/LC_MESSAGES/vlc.mo
share/locale/nn/LC_MESSAGES/vlc.mo
share/locale/oc/LC_MESSAGES/vlc.mo
share/locale/pa/LC_MESSAGES/vlc.mo
share/locale/pl/LC_MESSAGES/vlc.mo
share/locale/ps/LC_MESSAGES/vlc.mo
share/locale/pt_BR/LC_MESSAGES/vlc.mo
share/locale/pt_PT/LC_MESSAGES/vlc.mo
share/locale/ro/LC_MESSAGES/vlc.mo
share/locale/ru/LC_MESSAGES/vlc.mo
share/locale/si/LC_MESSAGES/vlc.mo
share/locale/sk/LC_MESSAGES/vlc.mo
share/locale/sl/LC_MESSAGES/vlc.mo
share/locale/sq/LC_MESSAGES/vlc.mo
share/locale/sr/LC_MESSAGES/vlc.mo
share/locale/sv/LC_MESSAGES/vlc.mo
share/locale/ta/LC_MESSAGES/vlc.mo
share/locale/te/LC_MESSAGES/vlc.mo
share/locale/th/LC_MESSAGES/vlc.mo
share/locale/tr/LC_MESSAGES/vlc.mo
share/locale/tt/LC_MESSAGES/vlc.mo
share/locale/ug/LC_MESSAGES/vlc.mo
share/locale/uk/LC_MESSAGES/vlc.mo
share/locale/uz/LC_MESSAGES/vlc.mo
share/locale/vi/LC_MESSAGES/vlc.mo
share/locale/wa/LC_MESSAGES/vlc.mo
share/locale/zh_CN/LC_MESSAGES/vlc.mo
share/locale/zh_TW/LC_MESSAGES/vlc.mo
share/locale/zu/LC_MESSAGES/vlc.mo
share/metainfo/vlc.appdata.xml
share/vlc/skins2/default.vlt

sent 26,377 bytes  received 937 bytes  54,628.00 bytes/sec
total size is 67,471,846  speedup is 2,470.23 (DRY RUN)
```

Should be good to go
