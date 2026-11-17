From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.icalendar: 7.2.2 -> 7.3.0
Date: Tue, 17 Nov 2026 22:46:40 +0000
Message-ID: <586503.c6963223388@nixpkgs.nixlore.dev>
In-Reply-To: <586503@nixpkgs.nixlore.dev>
References: <586503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586503#issuecomment-6963223388
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 586503`
Commit: [`06231d4ed388ff4247483b8117f8e02b8b8a9724`](https://github.com/NixOS/nixpkgs/commit/06231d4ed388ff4247483b8117f8e02b8b8a9724) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06231d4ed388ff4247483b8117f8e02b8b8a9724..pull/586503/head))
Merge: [`52d3850f9eb413e8a12a397055dad6acb07ee5b9`](https://github.com/NixOS/nixpkgs/commit/52d3850f9eb413e8a12a397055dad6acb07ee5b9)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44184061777/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/3s5iazjjqyik10afd396119cr4ja3ig1-khal-0.14.1-doc \
  /nix/store/ga91jig03zicfwsjiymmy9xfg8cg556q-inventree-1.7.2 \
  /nix/store/hqfp9dvlba1zn3hhl7wsqq6gaqj015n1-python3.13-mergecal-0.6.1 \
  /nix/store/bzawg45yh42rfw72p5hjcfrx44prg3xv-homeassistant-test-caldav-2026.11.1 \
  /nix/store/sgfvy99z3za41g4iyihkvyjl08bv98fj-mutt-ics-0.9.2-dist \
  /nix/store/83a1ww5vl14f39nl8qbgm3xcny0zgl64-errands-46.2.10 \
  /nix/store/q5w8hska1db0pi5k1yr1pllw96h5syf4-timeline-2.11.0 \
  /nix/store/5d5wlhc4xkmvy7i3krpwgjxzfjwxmdrq-autosuspend-11.3.0 \
  /nix/store/lr1abcwlx6yqz5jlzs0x2jzznhysjmgf-mutt-ics-0.9.2 \
  /nix/store/4gl12iizlfj0lmb3izn1ngla475j3j5c-python3.13-mergecal-0.6.1-dist \
  /nix/store/90bhn64rdcc8qs724lq9nphyv73s8y62-python3.13-caldav-3.7.0-dist \
  /nix/store/hwa0jzfkajdzlmsygpw0ysjpakl7mk1d-todoman-4.7.0-dist \
  /nix/store/riv9ysk15p24rxh9a6xvcyj6wqldb3vz-pimsync-0.7.0 \
  /nix/store/dp18czj07sv52aq2j2swbl9lxjzpq4fg-confy-0.9.2 \
  /nix/store/ncr22q4r80gzik9v03qzh36qrgy4i3pr-open-web-calendar-1.51 \
  /nix/store/2m6kk9kpf8542fnj3r4lg5s233ry8zmd-python3.13-django-ical-1.9.2-dist \
  /nix/store/c6a702h1jdrsscdch0a98sqmr4r31654-python3.13-icalevents-0.3.1-dist \
  /nix/store/7k69523i70cs32bpq4jb2nzh7pl9iw7p-python3.13-bokeh-sampledata-2025.0-dist \
  /nix/store/ygxvjrc6rl2qrlnczipcpvb9h65fn5g7-python3.14-recurring-ical-events-3.9.0 \
  /nix/store/wpy4w6hf5gs8xzcaymhzbz6c7w5fm7zk-python3.13-icalendar-compatibility-0.1.5-dist \
  /nix/store/ldq2yr4b50ypk7w3j44kwb9hgfvrp5lw-python3.14-JosephAbbey-calendar_export-0.2.0 \
  /nix/store/m04ihgzply66ni8skaf0is65fnwkxgy9-autosuspend-11.3.0-doc \
  /nix/store/7b92mij2w103r0cg950a45kwg5dzljm2-python3.14-mergecal-0.6.1-dist \
  /nix/store/swda83wywq081h29jnhp4mryid0mhc0g-calcure-3.4-dist \
  /nix/store/9vjsplwl0jblc8s9jxzxhqwvcwih3cx5-python3.14-bokeh-sampledata-2025.0-dist \
  /nix/store/79m6q2wmv2k8zb2j4ypq3vp8iv4ra8r6-gtg-0.6.1 \
  /nix/store/6sshbj4sk5zwfp7fwmxl96x5fa3n7cjd-python3.13-caldav-3.7.0 \
  /nix/store/wh96v2lmqiwl057d003wpiaima11syj3-khal-0.14.1-man \
  /nix/store/1fcli1pgajb1kx6iy1s02ngwh5szzbj7-python3.13-django-ical-1.9.2 \
  /nix/store/p3is1yv8565nzi25n7mzh46bp5j6amqz-clockenstein-2.0.3 \
  /nix/store/wnbfddrgmsw775r3qv0ksdvgibzrhpnl-python3.13-recurring-ical-events-3.9.0-dist \
  /nix/store/jhinp371k7jhqpnlxyw4mq45lgir8xkw-open-web-calendar-1.51-dist \
  /nix/store/lhn96ali1d87g97hm5rpn4azlch9lgxr-python3.14-bokeh-sampledata-2025.0 \
  /nix/store/rx7ghz7hvz044d6pykr5rzbb0sf38s85-khal-0.14.1 \
  /nix/store/aza0cz7njqr1qdb0ibx7wqwj7wggyl9c-autosuspend-11.3.0-man \
  /nix/store/imbbq3jav204x90vh6gyayfivz8m1yg5-python3.14-icalevents-0.3.1-dist \
  /nix/store/fvxx5k5kvxif0pnfgzxwpf49fx2j5xxl-python3.14-caldav-3.7.0-dist \
  /nix/store/cxm71bqkd2ilmbqy3lnj2ja83jb9n51d-python3.14-netbox-notices-1.4.0-dist \
  /nix/store/a6v8jwf3r4r51c74bz371x2knkbdjm8v-python3.13-icalendar-7.3.0-dist \
  /nix/store/xghxhwypla6hcc6r5pzq3kwwa634vsz6-python3.14-tandoor-recipes-2.7.2 \
  /nix/store/57nd7hpvahcan6r174c93va8mby32m6q-python3.14-x-wr-timezone-2.0.1 \
  /nix/store/0lsp9pzi52wwx5v3ljjwnrzx5g064c8z-python3.14-icalendar-7.3.0 \
  /nix/store/skf9wry8b4la7z0jsk7g3ayxxckd3wyq-python3.14-mergecal-0.6.1 \
  /nix/store/c2lpcpdvjz02n89vl1wqzcmgif7jm74k-python3.13-django-scheduler-0.11.0 \
  /nix/store/j8mvrv4bn69z8fy87sqln6nnnn05dyf7-python3.14-icalendar-searcher-1.3.0 \
  /nix/store/frcbg2rax5cchbh1wa2b382m7a9w34qy-autosuspend-11.3.0-dist \
  /nix/store/1j2h0s9hjx9gbzj5hy16s5il28i876y1-xandikos-0.4.9-dist \
  /nix/store/lxlcy995lf5gcas36yaffn6il7lsqx8n-python3.14-icalendar-7.3.0-dist \
  /nix/store/w93v2zwykkvmjdd76sw563910v1hbxp5-python3.14-icalevents-0.3.1 \
  /nix/store/7cpy5racj9943cr2dsvjrp3b613a8gv0-python3.13-icalendar-7.3.0 \
  /nix/store/az838p3l63zljqnyb470933mwwsfy3y7-python3.13-recurring-ical-events-3.9.0 \
  /nix/store/3xsbg50ai26lfiw3cbmf82qm9lyz2psl-python3.14-icalendar-compatibility-0.1.5 \
  /nix/store/kvzlfb0pb0c5kzjw3bjlayibx789s4jy-python3.13-icalendar-searcher-1.3.0-dist \
  /nix/store/61vzn0s0mrfdw9na9md8ni1p7gpg920i-python3.13-x-wr-timezone-2.0.1-dist \
  /nix/store/irxvhvrjgfqxz05drhc7q85cvxsxiqqs-python3.14-mampfes-waste_collection_schedule-2.36.0 \
  /nix/store/wdnmgkb9h5s5xxf5l24bn02lf48csg82-python3.14-netbox-notices-1.4.0 \
  /nix/store/nzgxm0pm9vribxyclm1iz83038qv56cg-ical2orgpy-0.5-dist \
  /nix/store/xhdll88q619166xf2ak6vqhhr3piynb5-python3.14-django-scheduler-0.11.0 \
  /nix/store/zs72srypj4df534jxjcldadm4v131bg7-python3.13-icalevents-0.3.1 \
  /nix/store/bamgiqjmirg7j130x59ikdlqs6j4pgk7-calcure-3.4 \
  /nix/store/nhy4n8423vpxdyai7l34g8h0hai68xfq-inventree-1.7.2-dist \
  /nix/store/nk1wki3iklw4yvhyg19kslzkjbfwhp55-python3.14-caldav-3.7.0 \
  /nix/store/mz2jzxy37ryyw1jvypifr49rgl09mln7-xandikos-0.4.9 \
  /nix/store/sjnv90iq6d6xhn3qlq6m2j1bwy2bxmaq-python3.13-icalendar-compatibility-0.1.5 \
  /nix/store/4d1w4r0ya4knmm9ijam3s1ssf86rrp5c-python3.13-icalendar-searcher-1.3.0 \
  /nix/store/68hwf4mlh0bnldikr50nif1x6vl6djmv-python3.14-django-ical-1.9.2-dist \
  /nix/store/cbyq2x7yd1cwrx6szdp191hbgfwjdn08-khal-0.14.1-dist \
  /nix/store/0fg0dqi6hxa6g9fb3ni7hphkb1hcfgc8-python3.14-recurring-ical-events-3.9.0-dist \
  /nix/store/r50c8yizmv29w4405q04h19q85alm6pq-calendar-cli-1.0.3 \
  /nix/store/v3nm4207dz81xh5l5plhvjgjgmnpivim-calendar-cli-1.0.3-dist \
  /nix/store/mcpzpcv1vma7jxdmknhk227ybpdp2z90-yokadi-1.3.0 \
  /nix/store/371i73abgxvcmp7v33ig71f6185z6wkv-todoman-4.7.0 \
  /nix/store/vcgn0dxi0cv8yjxvsdlns83s43kp6hl7-todoman-4.7.0-man \
  /nix/store/cglhpwmcf473ikpdgz7lpibz4sk8vxzg-python3.14-x-wr-timezone-2.0.1-dist \
  /nix/store/vws4l0pj6q4k4g607fnnxx72747lx9ak-python3.13-bokeh-sampledata-2025.0 \
  /nix/store/x8hbmrirxfbdjk6nc49mdhr1zibgp4ws-python3.14-django-scheduler-0.11.0-dist \
  /nix/store/b0lxh6k5c6vq5hd5lixp00x2ds9qbqib-todoman-4.7.0-doc \
  /nix/store/py20z1ma8x232h0m4pj17yz50acqcvs3-ical2orgpy-0.5 \
  /nix/store/3l6p1ks789yp84hgqycn6brp5ikc2r04-yokadi-1.3.0-dist \
  /nix/store/j6508a5dnp4470vdd2nml3ykn35xpw4z-topydo-0.16 \
  /nix/store/mfcr1pymlhxj07ychq5pqaygg02slnm4-python3.13-django-scheduler-0.11.0-dist \
  /nix/store/xjs40c3v22a8pph2l1i1ls17g1jhlnwk-python3.13-x-wr-timezone-2.0.1 \
  /nix/store/23ib16h1xfk8fcwi25lm3gyvim4vmg3k-python3.14-icalendar-searcher-1.3.0-dist \
  /nix/store/l0dahsa1k8ikh7brlhni1yjg5k2g61ia-python3.14-icalendar-compatibility-0.1.5-dist \
  /nix/store/57shs66lpb5l0dhl0s0f84bfy6nq253v-topydo-0.16-dist \
  /nix/store/ds2j8wqs043jimpjxndn6r8q02skrz8y-python3.14-django-ical-1.9.2
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- froide
- froide-govplan
- oncall
- python314Packages.hvplot
- python313Packages.hvplot
- python314Packages.intake
- python313Packages.intake

  :white_check_mark: 45 packages built:

- calcure
- autosuspend
- calendar-cli
- confy
- errands
- clockenstein
- gtg
- home-assistant-custom-components.calendar_export
- ical2orgpy
- home-assistant-custom-components.waste_collection_schedule
- mutt-ics
- khal
- open-web-calendar
- pimsync
- python313Packages.bokeh-sampledata
- inventree
- netboxPlugins.netbox-notices
- python313Packages.caldav
- python313Packages.django-scheduler
- python313Packages.icalendar
- python313Packages.icalendar-compatibility
- python313Packages.django-ical
- python313Packages.icalendar-searcher
- python313Packages.icalevents
- python313Packages.mergecal
- python313Packages.recurring-ical-events
- python313Packages.x-wr-timezone
- python314Packages.bokeh-sampledata
- python314Packages.caldav
- python314Packages.django-ical
- python314Packages.django-scheduler
- python314Packages.icalendar
- python314Packages.icalendar-compatibility
- python314Packages.icalendar-searcher
- python314Packages.icalevents
- python314Packages.mergecal
- python314Packages.recurring-ical-events
- python314Packages.x-wr-timezone
- timeline
- todoman
- topydo
- xandikos
- yokadi
- tests.home-assistant-components.caldav
- tandoor-recipes
