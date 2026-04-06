From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qradiolink
Date: Mon, 06 Apr 2026 13:27:03 +0000
Message-ID: <507271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507271
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`environment.systemPackages = [ pkgs.qradiolink ];`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/325672074

### Relevant log output

```console
g++ -Wl,-O1 -Wl,-rpath,/nix/store/mvn934n2wbji6birxdfgl6qf0f9mn4n7-qtbase-5.15.18/lib -Wl,-rpath-link,/nix/store/ibhvfxcxchvk21hz65rw5p5gc1kxf0rv-qtmultimedia-5.15.18/lib -Wl,-rpath-link,/nix/store/mvn934n2wbji6birxdfgl6qf0f9mn4n7-qtbase-5.15.18/lib -o qradiolink main.o dmrcontrol.o dmrtiming.o dmrutils.o bursttimer.o dmrframe.o crc32.o devices.o gpredictcontrol.o gr_demod_m17.o gr_dmr_dmo_sink.o gr_dmr_source.o gr_demod_mmdvm_multi.o gr_demod_mmdvm_multi2.o gr_mmdvm_sink.o gr_mmdvm_source.o gr_mod_dmr.o gr_mod_m17.o gr_mod_mmdvm_multi.o gr_mod_mmdvm_multi2.o gr_zero_idle_bursts.o rssi_tag_block.o limerfecontroller.o mainwindow.o audioencoder.o audioprocessor.o udpclient.o videoencoder.o imagecapture.o mumbleclient.o layer2.o audiowriter.o audioreader.o audiorecorder.o mumblechannel.o radiochannel.o relaycontroller.o radiocontroller.o commandprocessor.o telnetserver.o settings.o sslclient.o station.o logger.o gr_modem.o audiomixer.o telnetclient.o Mumble.pb.o QRadioLink.pb.o utils.o filt.o compressor.o snd.o mem.o netdevice.o layer1framing.o limits.o zeromqclient.o freqctrl.o plotter.o plotter_time.o skinneddial.o rssi_block.o gr_mod_base.o gr_demod_base.o gr_demod_mmdvm.o gr_mod_mmdvm.o gr_demod_freedv.o gr_mod_freedv.o gr_deframer_bb.o gr_audio_source.o gr_audio_sink.o gr_4fsk_discriminator.o gr_const_sink.o rx_fft.o emphasis.o dsss_encoder_bb_impl.o dsss_decoder_cc_impl.o gr_byte_source.o gr_bit_sink.o gr_dmr_sink.o gr_sample_sink.o gr_demod_2fsk.o gr_demod_gmsk.o gr_demod_4fsk.o gr_demod_am.o gr_demod_nbfm.o gr_demod_bpsk.o gr_demod_dsss.o gr_demod_dmr.o gr_demod_qpsk.o gr_demod_ssb.o gr_demod_wbfm.o gr_mod_2fsk.o gr_mod_gmsk.o gr_mod_4fsk.o gr_mod_am.o gr_mod_bpsk.o gr_mod_dsss.o gr_mod_nbfm.o gr_mod_qpsk.o gr_mod_ssb.o clipper_cc_impl.o stretcher_cc_impl.o device_handler.o source_impl.o sink_impl.o dsp.o M17Callsign.o M17DSP.o M17FrameDecoder.o M17FrameEncoder.o M17Golay.o M17LinkSetupFrame.o M17Transmitter.o AMBEFEC.o BCH.o BPTC19696.o CRC.o DMRCSBK.o DMRData.o DMRDataHeader.o DMREMB.o DMREmbeddedData.o DMRFullLC.o DMRLC.o DMRShortLC.o DMRSlotType.o DMRSlotType2.o DMRTrellis.o Golay2087.o Golay24128.o Hamming.o Log.o QR1676.o RS129.o Sync.o Utils.o qrc_resources.o moc_mainwindow.o moc_dmrcontrol.o moc_dmrtiming.o moc_audioprocessor.o moc_gpredictcontrol.o moc_limerfecontroller.o moc_udpclient.o moc_imagecapture.o moc_layer2.o moc_audiowriter.o moc_audioreader.o moc_audiorecorder.o moc_mumblechannel.o moc_radiochannel.o moc_relaycontroller.o moc_commandprocessor.o moc_mumbleclient.o moc_telnetserver.o moc_sslclient.o moc_telnetclient.o moc_logger.o moc_gr_modem.o moc_audiomixer.o moc_netdevice.o moc_radiocontroller.o moc_layer1framing.o moc_zeromqclient.o moc_freqctrl.o moc_plotter.o moc_plotter_time.o moc_skinneddial.o moc_gr_mod_base.o moc_gr_demod_base.o   -L/nix/store/1fy4004v7q0xi6c5jrr7ld2dinh22vy7-libglvnd-1.7.0/lib -lgnuradio-pmt -lgnuradio-analog -lgnuradio-fft -lgnuradio-vocoder -lgnuradio-zeromq -lgnuradio-osmosdr -lgnuradio-uhd -luhd -lvolk -lfmt -lgnuradio-blocks -lgnuradio-filter -lgnuradio-digital -lgnuradio-runtime -lgnuradio-fec -lboost_system -lpthread -lopus -lcodec2 -ljpeg -lconfig++ -lspeexdsp -lftdi -lsndfile -llog4cpp -lLimeSuite -lzmq -ldl -lSoapySDR -L/nix/store/m6q48f6svqnfbvyqkis60a6vw5ww0v57-protobuf-34.0/lib -L/nix/store/chzbn020gimzfr58j2jkzmppwbbzx6g7-abseil-cpp-20260107.1/lib -lprotobuf -labsl_log_internal_check_op -labsl_die_if_null -labsl_log_internal_conditions -labsl_log_internal_message -labsl_examine_stack -labsl_log_internal_format -labsl_log_internal_nullguard -labsl_log_internal_structured_proto -labsl_log_internal_log_sink_set -labsl_log_sink -labsl_log_entry -labsl_log_internal_proto -labsl_flags_internal -labsl_flags_marshalling -labsl_flags_reflection -labsl_flags_private_handle_accessor -labsl_flags_commandlineflag -labsl_flags_commandlineflag_internal -labsl_flags_config -labsl_flags_program_name -labsl_log_initialize -labsl_log_internal_globals -labsl_log_globals -labsl_vlog_config_internal -labsl_log_internal_fnmatch -labsl_raw_hash_set -labsl_hashtablez_sampler -labsl_random_distributions -labsl_random_seed_sequences -labsl_random_internal_entropy_pool -labsl_random_internal_randen -labsl_random_internal_randen_hwaes -labsl_random_internal_randen_hwaes_impl -labsl_random_internal_randen_slow -labsl_random_internal_platform -labsl_random_internal_seed_material -labsl_random_seed_gen_exception -labsl_statusor -labsl_status -labsl_cord -labsl_cordz_info -labsl_cord_internal -labsl_cordz_functions -labsl_exponential_biased -labsl_cordz_handle -labsl_crc_cord_state -labsl_crc32c -labsl_crc_internal -labsl_crc_cpu_detect -labsl_leak_check -labsl_strerror -labsl_str_format_internal -labsl_synchronization -labsl_graphcycles_internal -labsl_kernel_timeout_internal -labsl_stacktrace -labsl_borrowed_fixup_buffer -labsl_hash -labsl_city -labsl_symbolize -labsl_debugging_internal -labsl_demangle_internal -labsl_demangle_rust -labsl_decode_rust_punycode -labsl_utf8_for_code_point -labsl_malloc_internal -labsl_tracing_internal -labsl_time -labsl_civil_time -labsl_time_zone -lutf8_validity -lutf8_range -labsl_strings -labsl_strings_internal -labsl_int128 -labsl_base -lrt -labsl_spinlock_wait -labsl_throw_delegate -labsl_raw_logging_internal -labsl_log_severity -pthread /nix/store/ibhvfxcxchvk21hz65rw5p5gc1kxf0rv-qtmultimedia-5.15.18/lib/libQt5MultimediaWidgets.so /nix/store/ibhvfxcxchvk21hz65rw5p5gc1kxf0rv-qtmultimedia-5.15.18/lib/libQt5Multimedia.so /nix/store/mvn934n2wbji6birxdfgl6qf0f9mn4n7-qtbase-5.15.18/lib/libQt5Widgets.so /nix/store/mvn934n2wbji6birxdfgl6qf0f9mn4n7-qtbase-5.15.18/lib/libQt5Gui.so /nix/store/mvn934n2wbji6birxdfgl6qf0f9mn4n7-qtbase-5.15.18/lib/libQt5Network.so /nix/store/mvn934n2wbji6birxdfgl6qf0f9mn4n7-qtbase-5.15.18/lib/libQt5Core.so -lGL
/nix/store/rfp8lhk4dl9syfn64rwb3h3c73426p08-binutils-2.44/bin/ld: cannot find -lboost_system: No such file or directory
collect2: error: ld returned 1 exit status
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.10, NixOS, 25.11 (Xantusia), 25.11.20260401.bcd464c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4fs75lk37ssknyq7m39hals581izzd3i-source`

### Notify maintainers

@markuskowa

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507271
