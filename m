From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn-frontend: 1.25.0 -> 1.27.0
Date: Mon, 17 Aug 2026 06:57:31 +0000
Message-ID: <552804.c5312843853@nixpkgs.nixlore.dev>
In-Reply-To: <552804@nixpkgs.nixlore.dev>
References: <552804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552804#issuecomment-5312843853
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552804 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `43b6335d96ae625c79d7ca542b9aa61384160830`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- envision
- local-ai
- python313Packages.crawl4ai
- python313Packages.oryx
- python314Packages.crawl4ai

  :x: 9 packages failed to build:

- fotema
- opentrack
- python313Packages.mmcv
- python313Packages.piper-phonemize
- python314Packages.kserve
- python314Packages.mmcv
- python314Packages.piper-phonemize
- python314Packages.vllm
- vtk_9_6

  :white_check_mark: 225 packages built:

- adoptopenjdk-icedtea-web
- adscan
- aider-chat-full
- aider-chat-with-help
- aitrack
- alpaca
- babeldoc
- calibre
- calibre-no-speech
- colmap (colmapWithCuda)
- convertx
- credsweeper
- crewai
- crow-translate
- cudaPackages.cudnn-frontend
- deface
- docling
- docling-serve
- firefox
- firefox-beta
- firefox-beta-unwrapped
- firefox-devedition
- firefox-devedition-unwrapped
- firefox-esr-153
- firefox-esr-153-unwrapped
- firefox-mobile
- firefox-unwrapped
- firefoxpwa
- firefoxpwa-unwrapped
- frigate
- handy
- hieroglyphic
- hns
- hyprwhspr-rs
- icm
- ieda
- immich-machine-learning
- kikoplay
- lacus
- libretranslate
- librewolf
- librewolf-unwrapped
- livecaptions
- lms
- maa-assistant-arknights
- maa-cli
- magika
- magika-cli
- markitdown
- markitdown-mcp
- monado
- murmure
- newelle
- obs-studio-plugins.obs-backgroundremoval
- onnxruntime
- open-webui
- openseeface
- owocr
- paperless-ngx
- piper-phonemize
- piper-tts
- python313Packages.ale-py
- python313Packages.amd-quark
- python313Packages.apex
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.botorch
- python313Packages.brax
- python313Packages.chromadb
- python313Packages.cleanlab
- python313Packages.clu
- python313Packages.credsweeper
- python313Packages.crewai
- python313Packages.daft
- python313Packages.deepface
- python313Packages.distrax
- python313Packages.dm-sonnet
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.edward
- python313Packages.evosax
- python313Packages.fastembed
- python313Packages.faster-whisper
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.gliner
- python313Packages.gymnasium
- python313Packages.helium
- python313Packages.insightface
- python313Packages.keras
- python313Packages.kserve
- python313Packages.lacuscore
- python313Packages.langchain-chroma
- python313Packages.langchain-huggingface
- python313Packages.lerobot
- python313Packages.libretranslate
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llm-sentence-transformers
- python313Packages.magika
- python313Packages.manifest-ml
- python313Packages.markitdown
- python313Packages.minari
- python313Packages.minisbd
- python313Packages.mtcnn
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.nvidia-cudnn-frontend
- python313Packages.onnx-asr
- python313Packages.onnx-ir
- python313Packages.onnxruntime
- python313Packages.onnxscript
- python313Packages.optuna-dashboard
- python313Packages.pettingzoo
- python313Packages.pypasser
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.rembg
- python313Packages.retina-face
- python313Packages.rlax
- python313Packages.sentence-transformers
- python313Packages.sherpa-onnx
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.speechrecognition
- python313Packages.stable-baselines3
- python313Packages.syne-tune
- python313Packages.tami4edgeapi
- python313Packages.tensorflow-probability
- python313Packages.tf2onnx
- python313Packages.tianshou
- python313Packages.tinygrad
- python313Packages.torchrl
- python313Packages.transformer-engine
- python313Packages.transformer-engine-jax
- python313Packages.transformer-engine-pytorch
- python313Packages.translatehtml
- python313Packages.txtai
- python313Packages.ultralytics
- python313Packages.unstructured-inference
- python313Packages.vllm
- python313Packages.vmas
- python313Packages.vqgan-jax
- python313Packages.waymax
- python313Packages.whisperx
- python314Packages.amd-quark
- python314Packages.apex
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.chromadb
- python314Packages.credsweeper
- python314Packages.crewai
- python314Packages.daft
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.fastembed
- python314Packages.faster-whisper
- python314Packages.gliner
- python314Packages.helium
- python314Packages.insightface
- python314Packages.lacuscore
- python314Packages.langchain-chroma
- python314Packages.langchain-huggingface
- python314Packages.libretranslate
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-readers-docling
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.llm-sentence-transformers
- python314Packages.magika
- python314Packages.manifest-ml
- python314Packages.markitdown
- python314Packages.minisbd
- python314Packages.nvidia-cudnn-frontend
- python314Packages.onnx-asr
- python314Packages.onnx-ir
- python314Packages.onnxruntime
- python314Packages.onnxscript
- python314Packages.pypasser
- python314Packages.rapidocr
- python314Packages.rapidocr-onnxruntime
- python314Packages.rembg
- python314Packages.sentence-transformers
- python314Packages.sherpa-onnx
- python314Packages.speechrecognition
- python314Packages.tami4edgeapi
- python314Packages.tinygrad
- python314Packages.transformer-engine-pytorch
- python314Packages.translatehtml
- python314Packages.txtai
- python314Packages.ultralytics
- python314Packages.unstructured-inference
- python314Packages.whisperx
- rabbit-ng
- rapidraw
- rclip
- rembg
- seagoat
- sherpa-onnx
- sitespeed-io
- tests.home-assistant-components.tami4
- thunderbird (thunderbird-latest)
- thunderbird-153
- thunderbird-153-unwrapped
- thunderbird-latest-unwrapped
- ultralytics
- unbook
- unstructured-api
- vcmi
- vectorcode
- vimPlugins.vectorcode-nvim
- vllm
- voxtype-onnx
- whisper-ctranslate2
- whisperx
- wyoming-faster-whisper
- wyoming-piper

---

Error logs: `x86_64-linux`

fotema
<pre>= 7 , # [doc = &quot; This side data contains quality related information from the encoder.\n @code\n u32le quality factor of the compressed frame. Allowed range is between 1 (good) and FF_LAMBDA_MAX (bad).\n u8    picture type\n u8    error count\n u16   reserved\n u64le[error count] sum of squared differences between encoder in and output\n @endcode&quot;] AV_PKT_DATA_QUALITY_STATS = 8 , # [doc = &quot; This side data contains an integer value representing the stream index\n of a \&quot;fallback\&quot; track.  A fallback track indicates an alternate\n track to use when the current track can not be decoded for some reason.\n e.g. no decoder available for codec.&quot;] AV_PKT_DATA_FALLBACK_TRACK = 9 , # [doc = &quot; This side data corresponds to the AVCPBProperties struct.&quot;] AV_PKT_DATA_CPB_PROPERTIES = 10 , # [doc = &quot; Recommends skipping the specified number of samples\n @code\n u32le number of samples to skip from start of this packet\n u32le number of samples to skip from end of this packet\n u8    reason for start skip\n u8    reason for end   skip (0=padding silence, 1=convergence)\n @endcode&quot;] AV_PKT_DATA_SKIP_SAMPLES = 11 , # [doc = &quot; An AV_PKT_DATA_JP_DUALMONO side data packet indicates that\n the packet may contain \&quot;dual mono\&quot; audio specific to Japanese DTV\n and if it is true, recommends only the selected channel to be used.\n @code\n u8    selected channels (0=main/left, 1=sub/right, 2=both)\n @endcode&quot;] AV_PKT_DATA_JP_DUALMONO = 12 , # [doc = &quot; A list of zero terminated key/value strings. There is no end marker for\n the list, so it is required to rely on the side data size to stop.&quot;] AV_PKT_DATA_STRINGS_METADATA = 13 , # [doc = &quot; Subtitle event position\n @code\n u32le x1\n u32le y1\n u32le x2\n u32le y2\n @endcode&quot;] AV_PKT_DATA_SUBTITLE_POSITION = 14 , # [doc = &quot; Data found in BlockAdditional element of matroska container. There is\n no end marker for the data, so it is required to rely on the side data\n size to recognize the end. 8 byte id (as found in BlockAddId) followed\n by data.&quot;] AV_PKT_DATA_MATROSKA_BLOCKADDITIONAL = 15 , # [doc = &quot; The optional first identifier line of a WebVTT cue.&quot;] AV_PKT_DATA_WEBVTT_IDENTIFIER = 16 , # [doc = &quot; The optional settings (rendering instructions) that immediately\n follow the timestamp specifier of a WebVTT cue.&quot;] AV_PKT_DATA_WEBVTT_SETTINGS = 17 , # [doc = &quot; A list of zero terminated key/value strings. There is no end marker for\n the list, so it is required to rely on the side data size to stop. This\n side data includes updated metadata which appeared in the stream.&quot;] AV_PKT_DATA_METADATA_UPDATE = 18 , # [doc = &quot; MPEGTS stream ID as uint8_t, this is required to pass the stream ID\n information from the demuxer to the corresponding muxer.&quot;] AV_PKT_DATA_MPEGTS_STREAM_ID = 19 , # [doc = &quot; Mastering display metadata (based on SMPTE-2086:2014). This metadata\n should be associated with a video stream and contains data in the form\n of the AVMasteringDisplayMetadata struct.&quot;] AV_PKT_DATA_MASTERING_DISPLAY_METADATA = 20 , # [doc = &quot; This side data should be associated with a video stream and corresponds\n to the AVSphericalMapping structure.&quot;] AV_PKT_DATA_SPHERICAL = 21 , # [doc = &quot; Content light level (based on CTA-861.3). This metadata should be\n associated with a video stream and contains data in the form of the\n AVContentLightMetadata struct.&quot;] AV_PKT_DATA_CONTENT_LIGHT_LEVEL = 22 , # [doc = &quot; ATSC A53 Part 4 Closed Captions. This metadata should be associated with\n a video stream. A53 CC bitstream is stored as uint8_t in AVPacketSideData.data.\n The number of bytes of CC data is AVPacketSideData.size.&quot;] AV_PKT_DATA_A53_CC = 23 , # [doc = &quot; This side data is encryption initialization data.\n The format is not part of ABI, use av_encryption_init_info_* methods to\n access.&quot;] AV_PKT_DATA_ENCRYPTION_INIT_INFO = 24 , # [doc = &quot; This side data contains encryption info for how to decrypt the packet.\n The format is not part of ABI, use av_encryption_info_* methods to access.&quot;] AV_PKT_DATA_ENCRYPTION_INFO = 25 , # [doc = &quot; Active Format Description data consisting of a single byte as specified\n in ETSI TS 101 154 using AVActiveFormatDescription enum.&quot;] AV_PKT_DATA_AFD = 26 , # [doc = &quot; Producer Reference Time data corresponding to the AVProducerReferenceTime struct,\n usually exported by some encoders (on demand through the prft flag set in the\n AVCodecContext export_side_data field).&quot;] AV_PKT_DATA_PRFT = 27 , # [doc = &quot; ICC profile data consisting of an opaque octet buffer following the\n format described by ISO 15076-1.&quot;] AV_PKT_DATA_ICC_PROFILE = 28 , # [doc = &quot; DOVI configuration\n ref:\n dolby-vision-bitstreams-within-the-iso-base-media-file-format-v2.1.2, section 2.2\n dolby-vision-bitstreams-in-mpeg-2-transport-stream-multiplex-v1.2, section 3.3\n Tags are stored in struct AVDOVIDecoderConfigurationRecord.&quot;] AV_PKT_DATA_DOVI_CONF = 29 , # [doc = &quot; Timecode which conforms to SMPTE ST 12-1:2014. The data is an array of 4 uint32_t\n where the first uint32_t describes how many (1-3) of the other timecodes are used.\n The timecode format is described in the documentation of av_timecode_get_smpte_from_framenum()\n function in libavutil/timecode.h.&quot;] AV_PKT_DATA_S12M_TIMECODE = 30 , # [doc = &quot; HDR10+ dynamic metadata associated with a video frame. The metadata is in\n the form of the AVDynamicHDRPlus struct and contains\n information for color volume transform - application 4 of\n SMPTE 2094-40:2016 standard.&quot;] AV_PKT_DATA_DYNAMIC_HDR10_PLUS = 31 , # [doc = &quot; IAMF Mix Gain Parameter Data associated with the audio frame. This metadata\n is in the form of the AVIAMFParamDefinition struct and contains information\n defined in sections 3.6.1 and 3.8.1 of the Immersive Audio Model and\n Formats standard.&quot;] AV_PKT_DATA_IAMF_MIX_GAIN_PARAM = 32 , # [doc = &quot; IAMF Demixing Info Parameter Data associated with the audio frame. This\n metadata is in the form of the AVIAMFParamDefinition struct and contains\n information defined in sections 3.6.1 and 3.8.2 of the Immersive Audio Model\n and Formats standard.&quot;] AV_PKT_DATA_IAMF_DEMIXING_INFO_PARAM = 33 , # [doc = &quot; IAMF Recon Gain Info Parameter Data associated with the audio frame. This\n metadata is in the form of the AVIAMFParamDefinition struct and contains\n information defined in sections 3.6.1 and 3.8.3 of the Immersive Audio Model\n and Formats standard.&quot;] AV_PKT_DATA_IAMF_RECON_GAIN_INFO_PARAM = 34 , # [doc = &quot; Ambient viewing environment metadata, as defined by H.274. This metadata\n should be associated with a video stream and contains data in the form\n of the AVAmbientViewingEnvironment struct.&quot;] AV_PKT_DATA_AMBIENT_VIEWING_ENVIRONMENT = 35 , # [doc = &quot; The number of pixels to discard from the top/bottom/left/right border of the\n decoded frame to obtain the sub-rectangle intended for presentation.\n\n @code\n u32le crop_top\n u32le crop_bottom\n u32le crop_left\n u32le crop_right\n @endcode&quot;] AV_PKT_DATA_FRAME_CROPPING = 36 , # [doc = &quot; Raw LCEVC payload data, as a uint8_t array, with NAL emulation\n bytes intact.&quot;] AV_PKT_DATA_LCEVC = 37 , # [doc = &quot; This side data contains information about the reference display width(s)\n and reference viewing distance(s) as well as information about the\n corresponding reference stereo pair(s), i.e., the pair(s) of views to be\n displayed for the viewer&#x27;s left and right eyes on the reference display\n at the reference viewing distance.\n The payload is the AV3DReferenceDisplaysInfo struct defined in\n libavutil/tdrdi.h.&quot;] AV_PKT_DATA_3D_REFERENCE_DISPLAYS = 38 , # [doc = &quot; Contains the last received RTCP SR (Sender Report) information\n in the form of the AVRTCPSenderReport struct.&quot;] AV_PKT_DATA_RTCP_SR = 39 , # [doc = &quot; Extensible image file format metadata. The payload is a buffer containing\n EXIF metadata, starting with either 49 49 2a 00, or 4d 4d 00 2a.&quot;] AV_PKT_DATA_EXIF = 40 , # [doc = &quot; HDR dynamic metadata associated with a video frame. The payload is an\n AVDynamicHDRSmpte2094App5 type and contains information for color volume\n transform as specified in the SMPTE 2094-50 standard.&quot;] AV_PKT_DATA_DYNAMIC_HDR_SMPTE_2094_APP5 = 41 , # [doc = &quot; Dolby Vision enhancement-layer HEVC decoder configuration.\n Parsed from the @c hvcE box in ISOM-based containers or the\n corresponding BlockAdditionMapping in Matroska. The data is a raw\n HEVCDecoderConfigurationRecord as defined in ISO 14496-15.&quot;] AV_PKT_DATA_HEVC_CONF = ...
    |       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 --------------------------------------- not covered                                                                                                                                                                                                                                                                   --------------------- not covered
    = note: the matched value is of type `sys::AVPacketSideDataType`
help: ensure that all possible cases are being handled by adding a match arm with a wildcard pattern, a match arm with multiple or-patterns as shown, or multiple match arms
    |
152 ~             AV_PKT_DATA_EXIF =&gt; Type::EXIF,
153 ~             sys::AVPacketSideDataType::AV_PKT_DATA_DYNAMIC_HDR_SMPTE_2094_APP5 | sys::AVPacketSideDataType::AV_PKT_DATA_HEVC_CONF =&gt; todo!(),
    |

Some errors have detailed explanations: E0004, E0425, E0609.
For more information about an error, try `rustc --explain E0004`.
error: could not compile `ffmpeg-next` (lib) due to 14 previous errors
warning: build failed, waiting for other jobs to finish...
[3/4] Merging translations for data/app.fotema.Fotema.metainfo.xml
FAILED: [code=101] src/fotema
/nix/store/97d5ygrvqj55f4nx1x34wfdcc7qn11c0-coreutils-9.11/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/cavxgwfb7l7akyvvqvnl39d6nw0wckgh-cargo-1.97.1/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release &amp;&amp; cp src/release/fotema src/fotema
ninja: build stopped: subcommand failed.</pre>

python313Packages.mmcv
<pre>  File &quot;/nix/store/8bdakp8n36ss35adi3zr5ssnyk5bsl3k-python3.13-setuptools-80.10.2/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;/nix/store/8bdakp8n36ss35adi3zr5ssnyk5bsl3k-python3.13-setuptools-80.10.2/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/8bdakp8n36ss35adi3zr5ssnyk5bsl3k-python3.13-setuptools-80.10.2/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/63ffvgd2rzc5bs8qb9s249y9ri62ggp0-python3.13-torch-2.12.0/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 716, in build_extensions
    _check_cuda_version(compiler_name, compiler_version)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/63ffvgd2rzc5bs8qb9s249y9ri62ggp0-python3.13-torch-2.12.0/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 574, in _check_cuda_version
    raise RuntimeError(
    ...&lt;3 lines&gt;...
    )
RuntimeError: The current installed version of g++ (15.3.0) is greater than the maximum required version by CUDA 12.9. Please make sure to use an adequate version of g++ (&gt;=6.0.0, &lt;15.0).

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.piper-phonemize
<pre>stripping (with command strip and flags -S -p) in /nix/store/bqpn9mdp4vsfch1yilq0nvl908nxv807-python3.13-piper-phonemize-2023.11.14-4/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/8zfjv7n1lvaawxzq50kwx3hsd5khgjjf-python3.13-piper-phonemize-2023.11.14-4-dist
checking for references to /build/ in /nix/store/8zfjv7n1lvaawxzq50kwx3hsd5khgjjf-python3.13-piper-phonemize-2023.11.14-4-dist...
patching script interpreter paths in /nix/store/8zfjv7n1lvaawxzq50kwx3hsd5khgjjf-python3.13-piper-phonemize-2023.11.14-4-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: piper_phonemize
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;piper-phonemize&#x27; derivation has version &#x27;2023.11.14-4&#x27; but .dist-info/METADATA specifies version &#x27;1.2.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.mmcv
<pre>  File &quot;/nix/store/r7c6r921s2ky2ay7w0ipx75pk9n3hs4r-python3.14-setuptools-80.10.2/lib/python3.14/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;/nix/store/r7c6r921s2ky2ay7w0ipx75pk9n3hs4r-python3.14-setuptools-80.10.2/lib/python3.14/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/r7c6r921s2ky2ay7w0ipx75pk9n3hs4r-python3.14-setuptools-80.10.2/lib/python3.14/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/l1q9wyhl6hqahq0ci6mpw92djhdyph9i-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 716, in build_extensions
    _check_cuda_version(compiler_name, compiler_version)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/l1q9wyhl6hqahq0ci6mpw92djhdyph9i-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 574, in _check_cuda_version
    raise RuntimeError(
    ...&lt;3 lines&gt;...
    )
RuntimeError: The current installed version of g++ (15.3.0) is greater than the maximum required version by CUDA 12.9. Please make sure to use an adequate version of g++ (&gt;=6.0.0, &lt;15.0).

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.piper-phonemize
<pre>stripping (with command strip and flags -S -p) in /nix/store/qbnrxyzlwq1ha0rs1nx963qwrrx2fz6b-python3.14-piper-phonemize-2023.11.14-4/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/b3gcdjszhcqad4p94vhrjy3xh02ilhgx-python3.14-piper-phonemize-2023.11.14-4-dist
checking for references to /build/ in /nix/store/b3gcdjszhcqad4p94vhrjy3xh02ilhgx-python3.14-piper-phonemize-2023.11.14-4-dist...
patching script interpreter paths in /nix/store/b3gcdjszhcqad4p94vhrjy3xh02ilhgx-python3.14-piper-phonemize-2023.11.14-4-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: piper_phonemize
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;piper-phonemize&#x27; derivation has version &#x27;2023.11.14-4&#x27; but .dist-info/METADATA specifies version &#x27;1.2.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.vllm
<pre>.6.1/lib/python3.14/site-packages:/nix/store/lk08achbz824fbh7awawmqgsgvh8r2yc-python3.14-sympy-1.14.0/lib/python3.14/site-packages:/nix/store/3yj1ba3j3ahmlrahdvngf1yr306z497j-python3.14-mpmath-1.4.1/lib/python3.14/site-packages:/nix/store/95801ymc6b6kn1i16a9zwzs9hcaap9pg-python3.14-pybind11-3.0.4/lib/python3.14/site-packages:/nix/store/36nh2rzgklc2fsarglszi7y573p2icjq-python3.14-triton-3.7.0/lib/python3.14/site-packages:/nix/store/l1q9wyhl6hqahq0ci6mpw92djhdyph9i-python3.14-torch-2.12.0/lib/python3.14/site-packages:/nix/store/wnwq8lj86567dqmq5a8q0a2k7z5p2dq6-python3.14-cffi-2.1.0/lib/python3.14/site-packages:/nix/store/9d2xibmlrvvw41syy3z0waa69vzyy6dk-python3.14-pycparser-3.00/lib/python3.14/site-packages:/nix/store/f0d56gfgfv1glggnqf21v4kbsm6jwrmr-python3.14-aioprometheus-unstable-2023-03-14/lib/python3.14/site-packages:/nix/store/yrd90ndrmmv3dmi9nvykv8ryvhlj7p15-python3.14-orjson-3.11.9/lib/python3.14/site-packages:/nix/store/savjvk08yk465fc564asrsv1a2vv9jg5-python3.14-quantile-python-1.1/lib/python3.14/site-packages:/nix/store/n957ylbqax92c31grilc3qaymqcbgpxf-python3.14-apache-tvm-ffi-0.1.13-post3/lib/python3.14/site-packages:/nix/store/y8ga5s18ng5lcn8fyzv16y0vvbi873nr-python3.14-amd-quark-0.11.1/lib/python3.14/site-packages:/nix/store/ng91m8gih45c9kccjdyrbhr40khn9ks3-python3.14-evaluate-0.4.6/lib/python3.14/site-packages:/nix/store/v6s6mqv47l7pf6cpzv2ahqmm82ljlvga-python3.14-datasets-4.5.0/lib/python3.14/site-packages:/nix/store/h878i61fp5rw570ixzma6b8yy07inhrk-python3.14-dill-0.4.1/lib/python3.14/site-packages:/nix/store/0p3453pv9ia429s5gzix2ni0fjspy208-python3.14-httpx-0.28.1/lib/python3.14/site-packages:/nix/store/rk9v5yral1fsx8r73j7k0z4wkhlhhgz8-python3.14-anyio-4.14.2/lib/python3.14/site-packages:/nix/store/5gnzi47n1l509jvifq0gxpvxcdpmi8fa-python3.14-idna-3.18/lib/python3.14/site-packages:/nix/store/5zxqjdmyb9yvanm8cz9g2km3cmf9wm1b-python3.14-certifi-2026.06.17/lib/python3.14/site-packages:/nix/store/v7ya5hkihm61nsg9617yypkgqq0q7n0l-python3.14-httpcore-1.0.9/lib/python3.14/site-packages:/nix/store/8vxpb03mszphdi4sm4xbn2bal992nmyk-python3.14-h11-0.16.0/lib/python3.14/site-packages:/nix/store/mkxh41m0v01z8kyaq5jqjmbkhvg3npzp-python3.14-huggingface-hub-1.27.0/lib/python3.14/site-packages:/nix/store/hqxygfhddqvns64dwsharihwzc96wiw3-python3.14-click-8.3.3/lib/python3.14/site-packages:/nix/store/l0484mf0xdgh4i5p93y46ndc56vf7012-python3.14-hf-xet-1.6.0/lib/python3.14/site-packages:/nix/store/ax9r74k7hy3wn6a4cbmamsmysrw1fajk-python3.14-pyyaml-6.0.3/lib/python3.14/site-packages:/nix/store/3hzln7nli9q4c1sjvn6llqcd3b4a3nf0-python3.14-tqdm-4.68.4/lib/python3.14/site-packages:/nix/store/jnni5v04qk4jcxbvn8s41819vnzvhzdk-python3.14-multiprocess-0.70.19/lib/python3.14/site-packages:/nix/store/dqlkbzknp8j79084x37a5ac6qfbyqjqs-python3.14-numpy-2.5.1/lib/python3.14/site-packages:/nix/store/78ir8q3r5sx8gqkq3yss1as76by78k5k-python3.14-pandas-3.0.4/lib/python3.14/site-packages:/nix/store/iwckkjf44ffy7zh9a1l89mik13ys4xk3-python3.14-python-dateutil-2.9.0.post0/lib/python3.14/site-packages:/nix/store/bzpgld7rwn4l506akacwb7r3pva0fk0j-python3.14-six-1.17.0/lib/python3.14/site-packages:/nix/store/j6yy68p55q6f5321lkljia8g33banz8g-python3.14-pytz-2026.2/lib/python3.14/site-packages:/nix/store/yysx3crh26wv8ahp48f3jaip88jnygis-python3.14-tzdata-2026.3/lib/python3.14/site-packages:/nix/store/wr14jmg59wd9myfs1mvfpq01fbzlqaiz-python3.14-pyarrow-24.0.0/lib/python3.14/site-packages:/nix/store/ihi6c82lh00hi5nbrch6hjlv2r0mc569-python3.14-requests-2.34.2/lib/python3.14/site-packages:/nix/store/kh47qjvh4im4k4pvmpx2wv4aacqln6xl-python3.14-charset-normalizer-3.4.9/lib/python3.14/site-packages:/nix/store/k3mrgl0kkp5pph0jnb2l1rrljnvqjx0s-python3.14-urllib3-2.7.0/lib/python3.14/site-packages:/nix/store/2pvvqjjq6q0yp96wdd58x3dk68cwv4np-python3.14-xxhash-3.8.1/lib/python3.14/site-packages:/nix/store/qb7lpdyy86kw689n0fy6j1al73y9p8f6-python3.14-aiohttp-3.14.3/lib/python3.14/site-packages:/nix/store/fwhxsng3bi6rjyj1w9a54mbhaa15n9ib-python3.14-aiohappyeyeballs-2.7.1/lib/python3.14/site-packages:/nix/store/jdqwxvn4mdndnil3y9jk237dyv0k45kh-python3.14-aiosignal-1.4.0/lib/python3.14/site-packages:/nix/store/3b6n01d2rzr8yjhp4apw2yvihsrfrw8m-python3.14-frozenlist-1.8.0/lib/python3.14/site-packages:/nix/store/73wawjyim6b4s116qqv4icwypks8hwcx-python3.14-attrs-26.1.0/lib/python3.14/site-packages:/nix/store/54gpdzzrd2kf53qhxyakd9a6dzsr9k8v-python3.14-multidict-6.7.1/lib/python3.14/site-packages:/nix/store/q8xq2xy6ij05a5sl78754lk09dpdm31g-python3.14-propcache-0.5.2/lib/python3.14/site-packages:/nix/store/2dfysi37hnjq1i212lnb84l70sf6gn2m-python3.14-yarl-1.24.5/lib/python3.14/site-packages:/nix/store/r0x3i7zvfsajv2avv3mpjzmxf6ka02pg-python3.14-aiodns-4.0.4/lib/python3.14/site-packages:/nix/store/fgdnr2s9a6fliqj93dgpzip2gp96fq06-python3.14-pycares-5.0.1/lib/python3.14/site-packages:/nix/store/gwyaqilhj7najkz88dkmzd7n2npf9kks-python3.14-brotli-1.2.0/lib/python3.14/site-packages:/nix/store/fai3mj4rqmj9v5b0wwcczfjsrrvfxg7q-python3.14-joblib-1.5.3/lib/python3.14/site-packages:/nix/store/q09fr41wc0ddw2n53g6hb92zp3qmh5nh-python3.14-lz4-4.4.5/lib/python3.14/site-packages:/nix/store/zwf04jlcaqk8nfkrgzxnvvkph08kza30-python3.14-psutil-7.2.2/lib/python3.14/site-packages:/nix/store/h5j31hd4n7fs4mwkvw9sh7b9mqhs0asv-python3.14-onnx-1.21.0/lib/python3.14/site-packages:/nix/store/1hh9hg3qadxk8ish77c9fal51fhzqd31-python3.14-ml-dtypes-0.5.4/lib/python3.14/site-packages:/nix/store/j6bymlkir5k9wimhx0x60l9wmkll5b72-python3.14-onnxscript-0.7.1/lib/python3.14/site-packages:/nix/store/49ypwlbpp0gfc3nalyqjr5iaifj3dg7h-python3.14-onnx-ir-0.2.1/lib/python3.14/site-packages:/nix/store/7zc91sdv0wd0rw9mwczj5v9vwy0qcwx6-python3.14-nvidia-ml-py-13.610.43/lib/python3.14/site-packages:/nix/store/l1rgwz5y0s7l8rn70vhc1zsqa9a0j7lk-python3.14-onnxslim-0.1.93/lib/python3.14/site-packages:/nix/store/4l6xyr6x8683i5q6sll05kkq8zwixniw-python3.14-colorama-0.4.6/lib/python3.14/site-packages:/nix/store/1z57bbx5i445k0s0paclw719wwmqvldi-python3.14-plotly-6.8.0/lib/python3.14/site-packages:/nix/store/s89wpnjhhs99y95p99sjfck8d487nkyw-python3.14-narwhals-2.23.0/lib/python3.14/site-packages:/nix/store/1r02vd1qh7hr65l6nlm1yi1m576czdna-python3.14-pydantic-2.13.4/lib/python3.14/site-packages:/nix/store/lk75b9kcfnfbx2plbvqnkhbr150ysbgn-python3.14-annotated-types-0.7.0/lib/python3.14/site-packages:/nix/store/cb1x80lppmmckr82a4564ici5g7jkn3j-python3.14-pydantic-core-2.46.4/lib/python3.14/site-packages:/nix/store/77sif89fsvkzn9lbq4hr1yfwima0k220-python3.14-typing-inspection-0.4.2/lib/python3.14/site-packages:/nix/store/xnndvc7n8039yd64szabnyx2r7bhvmxc-python3.14-rich-15.0.0/lib/python3.14/site-packages:/nix/store/rkpiax7mn7md238wiql1r6g43v3j189y-python3.14-markdown-it-py-4.2.0/lib/python3.14/site-packages:/nix/store/gn2zrfxv6ihkx76x48ikgakcif7ifmvi-python3.14-mdurl-0.1.2/lib/python3.14/site-packages:/nix/store/lw4i6cvwldn76m1c1k17n9qsxhlg83s2-python3.14-pygments-2.20.0/lib/python3.14/site-packages:/nix/store/hq1m5pdj79ykja7xhn74mk0ajmwd9nwb-python3.14-scipy-1.18.0/lib/python3.14/site-packages:/nix/store/lvy8nnxx86jgy1s7a39wdf0lmav66239-python3.14-sentencepiece-0.2.1/lib/python3.14/site-packages:/nix/store/4xk9pxh087kdxhmv4xnmzfa91d8xw4iq-python3.14-zstandard-0.25.0/lib/python3.14/site-packages:/nix/store/bgmhfhy5mnhjnjd914svvp285czhavhm-python3.14-anthropic-0.109.1/lib/python3.14/site-packages:/nix/store/nqfkfiz7n5vnll7d7nggfvmigalfh3mi-python3.14-distro-1.9.0/lib/python3.14/site-packages:/nix/store/1z2k9vwm6x43382afncy36kvp1grwh64-python3.14-docstring-parser-0.17.0/lib/python3.14/site-packages:/nix/store/lh0hm2cfwmkf40ll7nfifdlkfgr0ss1x-python3.14-jiter-0.12.0/lib/python3.14/site-packages:/nix/store/k7msifz3mad3sbadd8p9iqf4g9q6w5b7-python3.14-sniffio-1.3.1/lib/python3.14/site-packages:/nix/store/9wphxgnc0xmlbh243j5f02lkiina275k-python3.14-bitsandbytes-0.49.2/lib/python3.14/site-packages:/nix/store/s6rahg3fx4ixzxzpf5ld5ybcnpij8l5s-python3.14-trove-classifiers-2026.6.1.19/lib/python3.14/site-packages:/nix/store/8f3vvjxzvy14vkmj6yvdrlhn2hvly9qg-python3.14-blake3-1.0.8/lib/python3.14/site-packages:/nix/store/b350xyslm476xksghsc7pnkqhgjkxm7y-python3.14-cachetools-7.1.4/lib/python3.14/site-packages:/nix/store/k2ismq9v13xqy2zw3ynajbciqrn7v0zz-python3.14-cbor2-6.1.3/lib/python3.14/site-packages:/nix/store/sxg177a8261mnqg8xclxr89315q0cgpq-python3.14-compressed-tensors-0.17.1/lib/python3.14/site-packages:/nix/store/9iqkbbcli79b053gb1imnnfvv17c1myz-python3.14-frozendict-2.4.7/lib/python3.14/site-packages:/nix/store/555c1ykrf2r8zavwbbm1ihb6bbpla1cr-python3.14-loguru-0.7.3/lib/python3.14/site-packages:/nix/store/ykqxpygs154q9xv7i42d7lz6k31l0awb-python3.14-transformers-5.15.0/lib/python3.14/site-packages:/nix/store/iaf80bchl5p8ppyhmsnw0s3x6l6qrd8c-python3.14-regex-2026.7.11/lib/python3.14/site-packages:/nix/store/37gx4slkv6wldkcfdi1fg4ypqih2c9q1-python3.14-safetensors-0.8.0/lib/python3.14/site-packages:/nix/store/wvbzmrk3xbdw11szg50b2zjrxjwxg3fp-python3.14-tokenizers-0.22.2/lib/python3.14/site-packages:/nix/store/4pcpri175srgh255i4f1gs2krah76dqh-python3.14-typer-0.25.1/lib/python3.14/site-packages:/nix/store/8izk8b3xllk394b4gc0g43vv8yfz89in-python3.14-annotated-doc-0.0.4/lib/python3.14/site-packages:/nix/store/y094d3aw5jxbcbvi7wkqzk1s0jfl56sa-python3.14-shellingham-1.5.4/lib/python3.14/site-packages:/nix/store/7s0nl5jb6a76s8r0zr1y18fh9s7czxai-python3.14-depyf-0.20.0/lib/python3.14/site-packages:/nix/store/sh23l64rij5d7nh55j1xg21chhr614z8-python3.14-astor-0.8.1-unstable-2024-03-30/lib/python3.14/site-packages:/nix/store/qch8fxdm3vm0sjl0kq0g1mvs5gvnzbi7-python3.14-einops-0.8.2/lib/python3.14/site-packages:/nix/store/x9fdf6lnaha1647ns4mnwcjz62hrii59-python3.14-fastapi-0.139.0/lib/python3.14/site-packages:/nix/store/w4arhbs6ap33wi1pxai49hn17v6ygl8b-python3.14-starlette-1.3.1/lib/python3.14/site-packages:/nix/store/b1s0njg875f3cc96x48x5nnygrrgf477-python3.14-gguf-9967/lib/python3.14/site-packages:/nix/store/8f80q8bb0rqyrpn2qsris4mvyg9whl5q-python3.14-grpcio-reflection-1.83.0/lib/python3.14/site-packages:/nix/store/kv05b1amai0wmjym7h7v726hb4d03cyr-python3.14-ijson-3.5.1/lib/python3.14/site-packages:/nix/store/4wl7apyawqka92kf9rf3ic4x0sdibrrq-python3.14-importlib-metadata-9.0.0/lib/python3.14/site-packages:/nix/store/45k848k4yyizczj0dyd01b3c52adlpk6-python3.14-toml-0.10.2/lib/python3.14/site-packages:/nix/store/sf4kw3nr4kmcjphlnsxwwd0gq0dlai9k-python3.14-zipp-4.1.0/lib/python3.14/site-packages:/nix/store/p4rajac2lcwkgjvgqfpqjcj521chvl81-python3.14-kaldi-native-fbank-1.22.3/lib/python3.14/site-packages:/nix/store/8ml6l2zcbyg22h8q4izkvzb507mm8fdf-python3.14-llguidance-1.8.0/lib/python3.14/site-packages:/nix/store/drh596bcc5l66abhvvfgqzkcxg1qjyfc-python3.14-lm-format-enforcer-0.11.3/lib/python3.14/site-packages:/nix/store/jmiy8sxndipw2cdn26772rbsi6yzjdnb-python3.14-interegular-0.3.3/lib/python3.14/site-packages:/nix/store/ysvx6wj1pqbpr70afbl1iy7s0wqc6p16-python3.14-mcp-1.29.0/lib/python3.14/site-packages:/nix/store/kmqacif6ad3bmm1mhfgp7jssqg09axw8-python3.14-httpx-sse-0.4.3/lib/python3.14/site-packages:/nix/store/9wc76lg441yq68hwkkdbxnab41zfcwv9-python3.14-jsonschema-4.26.0/lib/python3.14/site-packages:/nix/store/fq25vjzbirmigy68cj7f2kf0ijnr1wgf-python3.14-jsonpath-ng-1.8.0/lib/python3.14/site-packages:/nix/store/3i2rbpnd5n7j7f011niszwi9f4m6r62y-python3.14-ply-3.11/lib/python3.14/site-packages:/nix/store/7rk81dyph6lqfs192nv6cs4mp57xbcal-python3.14-jsonschema-specifications-2025.9.1/lib/python3.14/site-packages:/nix/store/604l31x2ds02xmcrw3i1nd6pcbh6wffv-python3.14-referencing-0.37.0/lib/python3.14/site-packages:/nix/store/yxayzn6k4q1czdipa7pvlv8bq3bj1ym9-python3.14-rpds-py-2026.6.3/lib/python3.14/site-packages:/nix/store/88qkf4q445sd8m80ma3az7nr8k1sjml2-python3.14-pydantic-settings-2.12.0/lib/python3.14/site-packages:/nix/store/x22z7d4lgpxq2wnzv6l7lgbmxrlz39kd-python3.14-python-dotenv-1.2.2/lib/python3.14/site-packages:/nix/store/bmli0cvy0j7yvlr3fwlyzpdd0d8zw2xd-python3.14-pyjwt-2.13.0/lib/python3.14/site-packages:/nix/store/nwln9m8bf5032xi08vky428n8ll6b75n-python3.14-python-multipart-0.0.32/lib/python3.14/site-packages:/nix/store/cqqg33bsq2b4fgc0w694895612l1xygc-python3.14-sse-starlette-3.2.0/lib/python3.14/site-packages:/nix/store/hjn82zaa1qn2v324c0ylmnydfg2bhavi-python3.14-uvicorn-0.51.0/lib/python3.14/site-packages:/nix/store/a1bv5spjhngqdy6sa3q11af6iwcrz6jz-python3.14-mistral-common-1.11.7/lib/python3.14/site-packages:/nix/store/zxz3ikswq0fh3m4i75949hrmk94s8aq4-python3.14-pillow-12.3.0/lib/python3.14/site-packages:/nix/store/5nd549qjn9g82g4q6jb0lwl59x1c8k4w-python3.14-pydantic-extra-types-2.11.0/lib/python3.14/site-packages:/nix/store/yv3fpiqq6b5cgmj6xgw5faxg9yy966s0-python3.14-tiktoken-0.12.0/lib/python3.14/site-packages:/nix/store/jg19zkir0r03dhq4ink1d82h3r2cypa8-python3.14-blobfile-3.2.0/lib/python3.14/site-packages:/nix/store/qz9kqdj4n8c1gcm1v2qzavwh4pnphh45-python3.14-pycryptodomex-3.23.0/lib/python3.14/site-packages:/nix/store/00y36jaqjhqyyq3z1xajwc67xzq6ad6b-python3.14-lxml-6.1.1/lib/python3.14/site-packages:/nix/store/r8px8q0y9kgq9dazbgx5aa3ipjcxm8as-python3.14-model-hosting-container-standards-0.1.16/lib/python3.14/site-packages:/nix/store/l8xrswkv9705brj4i1d11k22myimppav-python3.14-jmespath-1.1.0/lib/python3.14/site-packages:/nix/store/2nm57s2jcssr8xvzlgcyhnnyh8np17sw-python3.14-supervisor-4.3.0/lib/python3.14/site-packages:/nix/store/m3wj0g3gh2rpyn81p499qhw46k7w93w1-python3.14-msgspec-0.21.1/lib/python3.14/site-packages:/nix/store/60xjyb2m2sqqy848nsmngk249lajbqxr-python3.14-numba-0.66.0/lib/python3.14/site-packages:/nix/store/qxaimf8z7lc9lgdkzmc8g124s7a29li6-python3.14-llvmlite-0.48.0/lib/python3.14/site-packages:/nix/store/kvhh37s29wzdf7z98270z2zd5s4pahb7-python3.14-openai-2.41.1/lib/python3.14/site-packages:/nix/store/sxsn0snpz5fz05qxnajpx3mkjfyzfxfb-python3.14-httpx-aiohttp-0.1.12/lib/python3.14/site-packages:/nix/store/k9dmlzvphp7hkmfdislgzrdzs2z8w3rv-python3.14-websockets-16.1/lib/python3.14/site-packages:/nix/store/7zv1kfqhk81k992difa3lyvf5clzc81h-python3.14-sounddevice-0.5.5/lib/python3.14/site-packages:/nix/store/nc7yrh52yk4bisk85vygdl7124ygmgvs-python3.14-openai-harmony-0.0.8/lib/python3.14/site-packages:/nix/store/w17cm653xfmirx6jk4l1fgkl7pn50a5h-python3.14-opencv-python-headless-4.13.0/lib/python3.14/site-packages:/nix/store/xgmb0vcwsy39pvj8fc9d44gghvbbjwyp-opencv-4.13.0/lib/python3.14/site-packages:/nix/store/ih2phbp1c6fkh8dpny6n4xhmrgif6ad3-python3.14-opentelemetry-api-1.43.0/lib/python3.14/site-packages:/nix/store/yjxpzx86saj4dnqhhpvvcw4bli20rx9h-python3.14-deprecated-1.3.1/lib/python3.14/site-packages:/nix/store/f9qjcd7fhra0cpykvvrkhsql3v5mn7xv-python3.14-wrapt-2.2.2/lib/python3.14/site-packages:/nix/store/3rdw62in5x9zm10klg4918r99vrqklim-python3.14-opentelemetry-exporter-otlp-1.43.0/lib/python3.14/site-packages:/nix/store/6vfqyp89l55gn52y5wll9qrc2a6xylhb-python3.14-opentelemetry-exporter-otlp-proto-grpc-1.43.0/lib/python3.14/site-packages:/nix/store/a9rf021nbaq2zrcvcwj1m32nf4pb9q8r-python3.14-googleapis-common-protos-1.73.0/lib/python3.14/site-packages:/nix/store/8kw3xfjxxf16sy60qfkj66c0bdh4lbz8-python3.14-opentelemetry-exporter-otlp-proto-common-1.43.0/lib/python3.14/site-packages:/nix/store/7hjg4hx4796xw0wv2nfxq5ngzcgikf3y-python3.14-opentelemetry-proto-1.43.0/lib/python3.14/site-packages:/nix/store/gxxhlzk01k0ff78158bhb29457nm7lp1-python3.14-opentelemetry-exporter-otlp-proto-http-1.43.0/lib/python3.14/site-packages:/nix/store/byxdby6zjvd0pkwpl37nhz5icqlp2swj-python3.14-opentelemetry-sdk-1.43.0/lib/python3.14/site-packages:/nix/store/5jcrkf8ig5kdf24b2clrdfci92mpiqpk-python3.14-opentelemetry-semantic-conventions-0.64b0/lib/python3.14/site-packages:/nix/store/6x00kid80if23qhqa07pahraassc6fah-python3.14-opentelemetry-semantic-conventions-ai-0.5.1/lib/python3.14/site-packages:/nix/store/iid8hm0xp5vac4jpkgjab7d1d4hiy4ch-python3.14-outlines-1.2.12/lib/python3.14/site-packages:/nix/store/16yipr4sjrfwnn52a6zhrx9wmyy2nrk7-python3.14-cloudpickle-3.1.2/lib/python3.14/site-packages:/nix/store/pm581lm4cq1nzfb0wpv5jsns4cnmfqm9-python3.14-diskcache-5.6.3/lib/python3.14/site-packages:/nix/store/jdj4856qspymrlq5v6cg45xa9lijayly-python3.14-genson-1.3.0/lib/python3.14/site-packages:/nix/store/cyx39fpxa8j5j5lyyvx34l8wgvwq8b1l-python3.14-lark-1.3.1/lib/python3.14/site-packages:/nix/store/aybi2jhny44pzjfnmwilniazhjlihnqb-python3.14-nest-asyncio-1.6.0/lib/python3.14/site-packages:/nix/store/a0zvxkmqkiy0fjmrp41cz1rr0avrx42s-python3.14-outlines-core-0.2.14/lib/python3.14/site-packages:/nix/store/wqx4jidm786k73v0c9a2m6a7ap5n251i-python3.14-pycountry-26.2.16/lib/python3.14/site-packages:/nix/store/bmsyn9pfl21i009cwihn5153radamhvr-python3.14-partial-json-parser-0.2.1.1.post7/lib/python3.14/site-packages:/nix/store/vmid0kxfn0knsd17qfmhcb8kn3a62ng0-python3.14-prometheus-fastapi-instrumentator-8.0.2/lib/python3.14/site-packages:/nix/store/ca9db02dqrm7lf27lcy2dli4n1ahvndh-python3.14-prometheus-client-0.25.0/lib/python3.14/site-packages:/nix/store/2lmdvhin2ar9v4p7jcg490dx4pnjcl37-python3.14-asgiref-3.11.1/lib/python3.14/site-packages:/nix/store/bnw232j5h5vq0qlqm513dvkhnfq55wqg-python3.14-py-cpuinfo-9.0.0-unstable-2022-11-20/lib/python3.14/site-packages:/nix/store/0906sdgjk8n2clbh4sk9lvfrfnsa1rik-python3.14-pybase64-1.4.3/lib/python3.14/site-packages:/nix/store/4gf9b7l3z37xkn0fj6sgcr2djns6f5z1-python3.14-python-json-logger-4.0.0/lib/python3.14/site-packages:/nix/store/rjgyvr9lp1bwna3zqp4684ic37i0hzid-python3.14-pyzmq-27.1.0/lib/python3.14/site-packages:/nix/store/79m2wyllljjb38miasr9fn5rh4hkxxb3-python3.14-ray-2.57.0/lib/python3.14/site-packages:/nix/store/k05ya4gi29rv5sk2gnd57wgiywwfyrb0-python3.14-msgpack-1.2.1/lib/python3.14/site-packages:/nix/store/s66dgwklk6rhkfkxmligg23ll1sjzgsv-python3.14-setproctitle-1.3.7/lib/python3.14/site-packages:/nix/store/3x7glf3bmq8d9gc87vckrg7693qh7ywl-python3.14-torchaudio-2.11.0/lib/python3.14/site-packages:/nix/store/3m5ylnh2ilvdbjfvm6a6qdzr2rrklkcf-python3.14-torchcodec-0.14.0/lib/python3.14/site-packages:/nix/store/byd442d7qkyfq1hls3alxw349sb912ql-python3.14-torchvision-0.27.0/lib/python3.14/site-packages:/nix/store/h22y88p4nc801qnnm5yyfdz0wph2q7dx-python3.14-xformers-0.0.35/lib/python3.14/site-packages:/nix/store/ylczfrp7v050k24397zh3k9kvphw2j8l-python3.14-xgrammar-0.1.33/lib/python3.14/site-packages:/nix/store/kl5zypkmm08wkwvz17wdw6w85fhwaip3-python3.14-httptools-0.8.0/lib/python3.14/site-packages:/nix/store/wmw1ikjhhvsjcjdcyk2ka6mk7pvqqwm9-python3.14-uvloop-0.22.1/lib/python3.14/site-packages:/nix/store/9m43rjc146sam5razmw6wwaj21j03vbf-python3.14-watchfiles-1.2.0/lib/python3.14/site-packages:/nix/store/7prmz30gv370akniz4j1cfaah8aqbvyp-python3.14-py-libnuma-1.2/lib/python3.14/site-packages:/nix/store/kj3jdkmzxxkjjjck3rn8dlvw518drdfh-python3.14-cupy-14.1.1/lib/python3.14/site-packages:/nix/store/ajyv17amq5dqcdp5gb3pjzhna23d45ff-python3.14-cuda-pathfinder-1.6.0/lib/python3.14/site-packages:/nix/store/3pp723sp6p6i9r2zlm49shdsdivmbb5n-python3.14-flashinfer-python-0.6.4/lib/python3.14/site-packages:/nix/store/chmvygf1arlc87hlsfigk67qcfkqklpy-python3.14-tabulate-0.10.0/lib/python3.14/site-packages:/nix/store/25pi3vlhny8p224knkx16lgsv1nwz3n0-python3.14-tokenspeed-mla-0.1.5/lib/python3.14/site-packages:/nix/store/7rsbqqy712zj54h8n0sr0hlg46gf9zx2-python3.14-nvidia-cutlass-dsl-4.6.0.dev0/lib/python3.14/site-packages:/nix/store/gnmlb2mskdsy2ksswky2g272nxd13vqn-python3.14-nvidia-cutlass-dsl-libs-base-4.6.0.dev0/lib/python3.14/site-packages:/nix/store/qdx3lk36b4bc488krnsqmin1ifakibf5-python3.14-cuda-bindings-12.9.7/lib/python3.14/site-packages:/nix/store/mfaq43c8bsc94qkhl0vgj31x2wzynfil-python3.14-tokenspeed-triton-3.7.10.post20260531/lib/python3.14/site-packages:/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python314.zip:/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14:/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/lib-dynload:/nix/store/58c366zzhg1mpah9zm8khpqy0cl3c4k8-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_vendor&#x27;, &#x27;-DFETCHCONTENT_BASE_DIR=/build/source/.deps&#x27;, &#x27;-DNVCC_THREADS=1&#x27;, &#x27;-DCMAKE_JOB_POOL_COMPILE:STRING=compile&#x27;, &#x27;-DCMAKE_JOB_POOLS:STRING=compile=40&#x27;, &#x27;-DCMAKE_CUDA_COMPILER=/nix/store/3d96wpyapvjcwb2axqzp5fbdzpnh95w3-cuda12.9-cuda_nvcc-12.9.86/bin/nvcc&#x27;]&#x27; returned non-zero exit status 1.

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

vtk_9_6
<pre>
  Targets not yet defined: usd_m, boost, python, arch, tf, gf, js, trace,
  work, plug, vt, ts, ar, kind, sdf, sdr, pcp, usd, usdGeom, usdVol,
  usdMedia, usdShade, usdLux, usdProc, usdRender, usdHydra, usdRi,
  usdSemantics, usdSkel, usdUI, usdUtils, usdPhysics, usdAbc, usdDraco,
  sdrOsl, usdShaders, vdf, ef, esf, esfUsd, exec, execUsd, execGeom, execIr,
  usdValidation, usdGeomValidators, usdPhysicsValidators, usdShadeValidators,
  usdSkelValidators, usdUtilsValidators, garch, hf, hio, cameraUtil, pxOsd,
  geomUtil, glf, hgi, hgiGL, hgiInterop, hd, hdar, hdGp, hdsi, hdSt, hdx,
  hdStorm, hdEmbree, hioOpenEXR, hioAvif, usdImaging, usdImagingGL,
  usdProcImaging, usdSkelImaging, usdVolImaging, usdAppUtils, usdviewq,
  sdrGlslfx

Call Stack (most recent call first):
  /nix/store/8kw4ij9z5yym1xg29ld506yfnf4zcz3s-python3.14-openusd-26.05/pxrConfig.cmake:122 (include)
  CMake/vtkModule.cmake:5394 (find_package)
  IO/USD/CMakeLists.txt:4 (vtk_module_find_package)

-- Configuring incomplete, errors occurred!</pre>
